{
  den,
  lib,
  ...
}: let
  name = "arexon";
  domain = "arexon.dev";
  email = "me@${domain}";
  did = "did:plc:zapw42b4yzzjy36ktpamvbha";
  publicSshKey = builtins.readFile ./public-ssh-key.pub;
in {
  options.arexon = lib.mkOption {
    description = "arexon's identity, for modules outside this aspect that need it.";
    type = lib.types.attrsOf lib.types.str;
    readOnly = true;
    default = {inherit name domain email did;};
  };

  config.den.aspects.arexon = {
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
