let
  stateVersion = "26.05";
in {
  den.aspects.core.homeManager = {
    home = {inherit stateVersion;};
  };

  den.aspects.core.nixos = {
    system = {inherit stateVersion;};
  };

  den.aspects.core.darwin = {
    system.stateVersion = 7;
  };
}
