{inputs, ...}: let
  theme = pkgs: "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
in {
  flake-file.inputs = {
    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.stylix.nixos = {pkgs, ...}: {
    imports = [inputs.stylix.nixosModules.stylix];

    stylix = {
      enable = true;
      autoEnable = false;
      base16Scheme = theme pkgs;
    };
  };

  den.aspects.stylix.darwin = {pkgs, ...}: {
    imports = [inputs.stylix.darwinModules.stylix];

    stylix = {
      enable = true;
      autoEnable = false;
      base16Scheme = theme pkgs;
    };
  };

  den.aspects.stylix.homeManager = {config, ...}: {
    stylix = {
      autoEnable = false;
      fonts = {
        sansSerif.name = "Lexend";
        serif.name = config.stylix.fonts.sansSerif.name;
        monospace.name = "Iosevka NF";
        emoji.name = "Noto Color Emoji";
      };
    };
  };

  den.aspects.gui.homeManager = {
    lib,
    pkgs,
    ...
  }: {
    stylix = lib.mkIf pkgs.stdenv.hostPlatform.isLinux {
      cursor = {
        name = "catppuccin-mocha-dark-cursors";
        package = pkgs.catppuccin-cursors.mochaDark;
        size = 24;
      };
      icons = {
        enable = true;
        dark = "Papirus";
        package = pkgs.papirus-icon-theme;
      };
      targets.gtk.enable = true;
    };
  };
}
