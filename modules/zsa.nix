{
  den.aspects.zsa.nixos = {
    hardware.keyboard.zsa.enable = true;
  };

  den.aspects.zsa.homeManager = {pkgs, ...}: {
    home.packages = with pkgs; [keymapp];
  };
}
