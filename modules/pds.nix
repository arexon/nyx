{
  config,
  den,
  ...
}: let
  inherit (config.arexon) domain;
in {
  den.aspects.pds = {
    includes = [den.aspects.caddy];

    nixos = {
      config,
      lib,
      ...
    }: let
      inherit (config.services.bluesky-pds) settings;
      upstream = "127.0.0.1:${toString settings.PDS_PORT}";
      systemctl = lib.getExe' config.systemd.package "systemctl";
    in {
      services.bluesky-pds = {
        enable = true;
        # PDS_JWT_SECRET, PDS_ADMIN_PASSWORD, PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX,
        # and optionally PDS_EMAIL_SMTP_URL + PDS_EMAIL_FROM_ADDRESS.
        environmentFiles = [config.age.secrets.pds-environment.path];
        pdsadmin.enable = true;
        settings = {
          PDS_HOSTNAME = "pds.${domain}";
          # Relays and indexes to announce the PDS to on startup. Tangled reads
          # from its own index rather than bsky.network.
          PDS_CRAWLERS = lib.concatStringsSep "," [
            "https://bsky.network"
            "https://index.tangled.network"
            "https://europe.firehose.network"
            "https://northamerica.firehose.network"
            "https://asia.firehose.network"
          ];
        };
      };

      systemd.services.bluesky-pds.restartTriggers = [
        (builtins.hashFile "sha256" config.age.secrets.pds-environment.file)
      ];

      # Handles on *.<PDS_HOSTNAME> get certificates on first use, but only for
      # names the PDS confirms it hosts.
      services.caddy = {
        globalConfig = ''
          on_demand_tls {
            ask http://${upstream}/tls-check
          }
        '';
        virtualHosts."${settings.PDS_HOSTNAME}, *.${settings.PDS_HOSTNAME}".extraConfig = ''
          tls {
            on_demand
          }
          reverse_proxy ${upstream}
        '';
      };

      # The PDS keeps its state in SQLite, so stop it while restic reads the files
      # to get a consistent copy. The cleanup runs even if the backup fails.
      services.restic.backups.pds = {
        initialize = true;
        paths = [settings.PDS_DATA_DIRECTORY];
        passwordFile = config.age.secrets.restic-password.path;
        backupPrepareCommand = "${systemctl} stop bluesky-pds.service";
        backupCleanupCommand = "${systemctl} start bluesky-pds.service";
        pruneOpts = [
          "--keep-daily 7"
          "--keep-weekly 4"
          "--keep-monthly 6"
        ];
        timerConfig = {
          OnCalendar = "daily";
          Persistent = true;
          RandomizedDelaySec = "1h";
        };
        repository = "s3:706f2c4fa9dc13b59493dae2d2b7b85a.r2.cloudflarestorage.com/pds";
        environmentFile = config.age.secrets.restic-r2-environment.path;
      };
    };
  };
}
