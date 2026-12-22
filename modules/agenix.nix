{inputs, ...}: {
  flake-file.inputs = {
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.aspects.agenix.nixos = {pkgs, ...}: {
    imports = [inputs.agenix.nixosModules.default];

    nixpkgs.overlays = [inputs.agenix.overlays.default];

    environment.systemPackages = with pkgs; [
      agenix
    ];

    age.secrets = {
      knot-environment.file = ../secrets/knot-environment.age;
      multi-scrobbler-environment.file = ../secrets/multi-scrobbler-environment.age;
      pds-environment.file = ../secrets/pds-environment.age;
      restic-password.file = ../secrets/restic-password.age;
      restic-r2-environment.file = ../secrets/restic-r2-environment.age;
    };
  };
}
