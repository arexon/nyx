{
  den.aspects.caddy.nixos = {
    services.caddy.enable = true;

    networking.firewall = {
      allowedTCPPorts = [80 443];
      allowedUDPPorts = [443];
    };
  };
}
