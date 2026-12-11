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
      rex
      shell
      ssh
      stylix
      tailscale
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
