{
  config,
  inputs,
  ...
}: let
  inherit (config.arexon) name;
  tailscaleLogin = "tailscale:arexon@github";
in {
  flake-file.inputs = {
    rex = {
      url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.rex.nixos = {
    imports = [inputs.rex.nixosModules.default];

    services.rex.loginServer = {
      enable = true;
      tailscaleServe.enable = true;
      accounts.${name}.principals = [tailscaleLogin];
      defaults.${tailscaleLogin} = name;
    };
  };

  # The NixOS module adds the ssh guard to /etc/ssh/ssh_config. nix-darwin has no Rex
  # module, so add the guard to the system ssh config here.
  den.aspects.rex.darwin = {pkgs, ...}: {
    programs.ssh.extraConfig = ''
      Include ${inputs.rex.packages.${pkgs.stdenv.hostPlatform.system}.rex}/share/rex/ssh_config.d/50-rex.conf
    '';
  };

  den.aspects.rex.homeManager = {
    imports = [inputs.rex.homeManagerModules.default];

    programs.rex = {
      enable = true;
      sshGuard = false;
    };

    xdg.configFile."rex" = {
      source = ./config;
      recursive = true;
    };

    programs.claude-code.settings.hooks.SessionStart = [
      {
        hooks = [
          {
            type = "command";
            command = "/bin/sh -c 'rex __internal session-start --agent claude 2>/dev/null || true'";
            timeout = 5;
          }
        ];
      }
    ];
  };
}
