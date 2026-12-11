let
  settings = {
    useGlobalPkgs = true;
    useUserPackages = true;
  };
in {
  flake-file.inputs = {
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  den.schema.host.includes = [
    {
      nixos.home-manager = settings;
      darwin.home-manager = settings;
    }
  ];
}
