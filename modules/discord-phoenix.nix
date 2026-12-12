{inputs, ...}: {
  # Temporary: remove once NixOS/nixpkgs#600743 is merged and `discord-phoenix`
  # reaches nixos-unstable.
  flake-file.inputs.nixpkgs-discord-phoenix = {
    url = "github:NixOS/nixpkgs?ref=refs/pull/600743/head";
    flake = false;
  };

  den.aspects.discord-phoenix.homeManager = {pkgs, ...}: let
    discord-phoenix = pkgs.callPackage "${inputs.nixpkgs-discord-phoenix}/pkgs/by-name/di/discord-phoenix/package.nix" {
      inherit discord-phoenix;
    };
  in {
    home.packages = [discord-phoenix];
  };
}
