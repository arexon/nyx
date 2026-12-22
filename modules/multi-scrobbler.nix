{config, ...}: let
  inherit (config.arexon) did;
in {
  den.aspects.multi-scrobbler.nixos = {
    config,
    lib,
    pkgs,
    ...
  }: let
    port = 9078;
    localPort = 9079;
    host = "${config.networking.hostName}.tailae51.ts.net:${toString port}";
    baseUrl = "https://${host}";
    stateDir = "/var/lib/multi-scrobbler";
    tailscale = lib.getExe config.services.tailscale.package;
    secret = config.age.secrets.multi-scrobbler-environment;
  in {
    systemd.services.multi-scrobbler = {
      description = "multi-scrobbler";
      after = ["network-online.target"];
      wants = ["network-online.target"];
      wantedBy = ["multi-user.target"];

      # See https://docs.multi-scrobbler.app/configuration/
      environment =
        {
          PORT = toString localPort;
          BASE_URL = baseUrl;
          ALLOWED_HOSTS = host;
          AUTH_MODE = "disabled";
          CONFIG_DIR = "${stateDir}/config";
          DATA_DIR = "${stateDir}/data";
          LOGS_DIR = "${stateDir}/logs";

          TEALFM_ID = "teal";
          TEALFM_IDENTIFIER = did;

          SPOTIFY_ID = "spotify";
          SPOTIFY_REDIRECT_URI = "${baseUrl}/callback";
        }
        // lib.optionalAttrs (config.time.timeZone != null) {
          TZ = config.time.timeZone;
        };

      restartTriggers = [(builtins.hashFile "sha256" secret.file)];

      serviceConfig = {
        ExecStart = lib.getExe pkgs.multi-scrobbler;
        # TEALFM_APP_PW, SPOTIFY_CLIENT_ID and SPOTIFY_CLIENT_SECRET.
        EnvironmentFile = secret.path;
        DynamicUser = true;
        StateDirectory = map (dir: "multi-scrobbler/${dir}") ["config" "data" "logs"];
        Restart = "on-failure";
        RestartSec = 5;
      };
    };

    systemd.services.multi-scrobbler-tailscale-serve = {
      description = "Tailscale Serve for multi-scrobbler";
      after = ["tailscaled.service" "multi-scrobbler.service"];
      requires = ["tailscaled.service" "multi-scrobbler.service"];
      wantedBy = ["multi-user.target"];
      serviceConfig = {
        Type = "oneshot";
        RemainAfterExit = true;
        ExecStartPre = "${tailscale} wait";
        ExecStart = "${tailscale} serve --bg --https=${toString port} http://127.0.0.1:${toString localPort}";
        ExecStop = "${tailscale} serve --https=${toString port} off";
        Restart = "on-failure";
        RestartSec = 5;
      };
    };
  };
}
