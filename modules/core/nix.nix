{inputs, ...}: let
  common = {
    nixpkgs = {
      config.allowUnfree = true;
      overlays = [inputs.self.overlays.default];
    };
    nix = {
      channel.enable = false;
      optimise.automatic = true;
      settings = {
        experimental-features = ["nix-command" "flakes" "pipe-operators"];
        trusted-users = ["@wheel" "@admin"];
        auto-optimise-store = true;
        use-xdg-base-directories = true;
      };
      gc = {
        automatic = true;
        options = "--delete-older-than 8d";
      };
    };
  };
in {
  den.aspects.core.nixos = {
    imports = [common];
    nix.gc.dates = "weekly";
  };

  den.aspects.core.darwin = {
    imports = [common];
    nix.gc.interval.Weekday = 0;
  };

  den.aspects.core.homeManager = {
    pkgs,
    config,
    ...
  }: {
    home.packages = with pkgs; [
      nixd
      alejandra
      nix-output-monitor
    ];

    programs.nh = {
      enable = true;
      flake = "${config.home.homeDirectory}/Projects/nyx";
    };

    # Darwin has no man-db package; cache gen only warns.
    programs.man.generateCaches = !pkgs.stdenv.hostPlatform.isDarwin;
  };
}
