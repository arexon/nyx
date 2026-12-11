{
  den.aspects.shell.nixos = {pkgs, ...}: {
    users.defaultUserShell = pkgs.fish;

    programs.fish.enable = true;
  };

  den.aspects.shell.darwin = {
    pkgs,
    config,
    ...
  }: {
    programs.fish.enable = true;
    environment.shells = [pkgs.fish];
    users.users.${config.system.primaryUser}.shell = pkgs.fish;
    homebrew.enableFishIntegration = true;
  };

  den.aspects.shell.homeManager = {
    home.shell.enableFishIntegration = true;
  };
}
