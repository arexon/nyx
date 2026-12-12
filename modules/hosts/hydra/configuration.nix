{
  den,
  inputs,
  ...
}: {
  den.hosts.aarch64-darwin.hydra = {
    instantiate = inputs.nix-darwin.lib.darwinSystem;
    users.arexon = {};
  };

  den.aspects.hydra = {
    includes = with den.aspects; [
      cli
      core
      discord-phoenix
      fonts
      gaming
      git
      gui
      helix
      rex
      shell
      spicetify
      stylix
      xdg
      zed
    ];

    darwin = {lib, ...}: {
      nixpkgs.hostPlatform = lib.mkDefault "aarch64-darwin";
    };
  };
}
