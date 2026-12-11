{
  den.aspects.shell.homeManager = {
    programs.direnv = {
      enable = true;
      config = {
        whitelist = {
          prefix = ["~/Projects"];
        };
        global = {
          hide_env_diff = true;
          warn_timeout = "0s";
        };
      };
      nix-direnv.enable = true;
    };
  };
}
