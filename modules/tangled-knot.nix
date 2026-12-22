{
  config,
  den,
  inputs,
  ...
}: let
  inherit (config.arexon) did domain email;
in {
  flake-file.inputs = {
    tangled.url = "git+https://tangled.org/did:plc:j5hmlfdrwkvtxm7cjmu7j2is";
  };

  den.aspects.tangled-knot = {
    includes = [den.aspects.caddy];

    nixos = {config, ...}: let
      inherit (config.services.tangled.knot-rs.settings) server;
    in {
      imports = [inputs.tangled.nixosModules.knot-rs];

      # Opens the SSH port (2222 by default). HTTP stays on loopback behind Caddy.
      services.tangled.knot-rs = {
        enable = true;
        environmentFile = config.age.secrets.knot-environment.path;
        settings = {
          server = {
            hostname = "knot.${domain}";
            admins = [did];
          };
          atproto.plc_directory = "https://plc.directory";
          # SHA-256 repos can't push to or fetch from SHA-1 hosts like GitHub.
          git.object_format = "sha1";
          contact.email = email;
          xrpc = {
            trusted_proxy_header = "x-forwarded-for";
            trusted_proxies = ["127.0.0.1" "::1"];
          };
        };
      };

      systemd.services.knot-rs.restartTriggers = [
        (builtins.hashFile "sha256" config.age.secrets.knot-environment.file)
      ];

      services.caddy.virtualHosts.${server.hostname}.extraConfig = ''
        reverse_proxy ${server.listen_addr}
      '';
    };
  };
}
