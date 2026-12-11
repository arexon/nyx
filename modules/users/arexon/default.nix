{den, ...}: let
  name = "arexon";
  email = "me@arexon.dev";
  publicSshKey = builtins.readFile ./public-ssh-key.pub;
in {
  den.aspects.arexon = {
    includes = [
      den.batteries.define-user
      den.batteries.host-aspects
    ];

    provides.to-hosts = {
      nixos.users.users.${name} = {
        extraGroups = ["wheel"];
        openssh.authorizedKeys.keys = [publicSshKey];
      };

      darwin.system.primaryUser = name;
    };

    homeManager.programs.git = {
      settings.user = {inherit name email;};
      signing.key = publicSshKey;
    };
  };
}
