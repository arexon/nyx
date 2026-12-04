{
  flake.modules.darwin.gui = {
    nixpkgs.config.permittedInsecurePackages = ["electron-39.8.10"];

    homebrew.casks = [
      "protonvpn"
      "bitwarden"
      "obs"
      "vorssaint"
      "abue-ammar/tinycast/tinycast"
      "tailscale-app"
      "handbrake-app"
    ];
  };

  flake.modules.homeManager.gui = {
    lib,
    pkgs,
    config,
    ...
  }: let
    inherit (pkgs.stdenv.hostPlatform) isLinux isDarwin;
  in {
    home.sessionVariables.SSH_AUTH_SOCK = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";

    home.packages = with pkgs;
      [
        blockbench
        firefox
        localsend
        losslesscut-bin
        vscodium
      ]
      ++ lib.optionals isLinux [
        gimp
        kdePackages.kdenlive
        totem # video thumbnails
        file-roller
        nautilus
        pavucontrol
        crosspipe
        gnome-text-editor
        imv
        mpv
        obs-studio
        bitwarden-desktop
      ]
      ++ lib.optionals isDarwin [
      ];
  };
}
