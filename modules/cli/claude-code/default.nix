{
  den.aspects.cli.homeManager = {
    pkgs,
    lib,
    config,
    ...
  }: let
    # Claude Code sources $CLAUDE_ENV_FILE before every Bash command, so this
    # line reruns direnv each time and picks up edits to flake.nix mid-session.
    direnvHook = pkgs.writeShellScript "claude-direnv-env" ''
      [ -n "$CLAUDE_ENV_FILE" ] || exit 0
      echo 'eval "$(${lib.getExe config.programs.direnv.package} export bash 2>/dev/null)"' >> "$CLAUDE_ENV_FILE"
    '';
  in {
    programs.claude-code = {
      enable = true;
      context = ./CLAUDE.md;

      mutableSettings = true;
      settings = {
        autoMemoryEnabled = false;
        spinnerTipsEnabled = false;
        awaySummaryEnabled = false;
        idleCompaction = false;
        theme = "dark-ansi";

        hooks.SessionStart = [
          {
            hooks = [
              {
                type = "command";
                command = "${direnvHook}";
              }
            ];
          }
        ];
      };
    };
  };
}
