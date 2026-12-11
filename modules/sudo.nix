{den, ...}: {
  den.aspects.core.includes = [den.aspects.sudo];

  den.aspects.sudo.nixos = {
    security.doas = {
      enable = true;
      extraRules = [
        {
          groups = ["wheel"];
          noPass = true;
          keepEnv = true;
        }
      ];
    };
  };

  den.aspects.sudo.darwin = {
    security.pam.services.sudo_local = {
      enable = true;
      touchIdAuth = true;
    };
  };
}
