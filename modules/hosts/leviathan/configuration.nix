{den, ...}: {
  den.hosts.x86_64-linux.leviathan.users.arexon = {};

  den.aspects.leviathan = {
    includes = with den.aspects; [
      agenix
      cli
      core
      disko
      git
      helix
      minecraft
      multi-scrobbler
      pds
      rex
      shell
      stylix
      tailscale
      tangled-knot
      v-rising
      xdg
    ];

    nixos = {
      lib,
      modulesPath,
      pkgs,
      ...
    }: {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        (modulesPath + "/profiles/qemu-guest.nix")
      ];

      boot.initrd = {
        availableKernelModules = ["ahci" "xhci_pci" "virtio_pci" "virtio_scsi" "sd_mod" "sr_mod"];
        kernelModules = ["dm-snapshot"];
      };

      boot.kernelPackages = pkgs.linuxPackages_latest;

      networking.useDHCP = lib.mkDefault true;

      services.tangled.knot-rs.settings.server.ssh_listen_addr = "[::]:22";

      # Agenix only finds the host key on its own while sshd is enabled.
      age.identityPaths = ["/etc/ssh/ssh_host_ed25519_key"];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

      xdg = {
        autostart.enable = false;
        icons.enable = false;
        mime.enable = false;
        sounds.enable = false;
      };
    };
  };
}
