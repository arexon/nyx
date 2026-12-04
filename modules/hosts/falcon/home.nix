{config, ...}: {
  flake.modules.homeManager."homes/arexon@falcon" = {
    imports = with config.flake.modules.homeManager; [
      arexon
      cli
      core
      fonts
      gaming
      ghostty
      git
      gui
      helix
      niri
      noctalia
      rex
      shell
      stylix
      water-reminders
      wayland-env
      wezterm
      xdg
      zsa
    ];

    programs.niri.settings.outputs."DP-1".mode = {
      width = 3440;
      height = 1440;
      refresh = 175.000;
    };
  };
}
