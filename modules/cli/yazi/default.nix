{
  den.aspects.cli.homeManager = {
    lib,
    pkgs,
    ...
  }: {
    stylix.targets.yazi.enable = true;

    programs.yazi = {
      enable = true;
      plugins = with pkgs.yaziPlugins; {
        git = git;
        smart-enter = smart-enter;
      };
      # Due to home.stateVersion being 25.11
      shellWrapperName = "y";
      initLua = ./init.lua;
      theme.icon.dirs = lib.mkBefore [
        {
          name = ".config";
          text = "";
        }
        {
          name = ".git";
          text = "";
        }
        {
          name = ".github";
          text = "";
        }
        {
          name = "Desktop";
          text = "";
        }
        {
          name = "Documents";
          text = "";
        }
        {
          name = "Downloads";
          text = "";
        }
        {
          name = "Pictures";
          text = "";
        }
        {
          name = "Movies";
          text = "";
        }
        {
          name = "games";
          text = "";
        }
        {
          name = "Projects";
          text = "";
        }
      ];
      settings = {
        plugin = {
          prepend_fetchers = [
            {
              group = "git";
              url = "*";
              run = "git";
            }
            {
              group = "git";
              url = "*/";
              run = "git";
            }
          ];
        };
        mgr = {
          ratio = [0 4 8];
          sort_by = "natural";
          sort_reverse = false;
          sort_dir_first = true;
          linemode = "size";
          show_hidden = true;
        };
        tasks.suppress_preload = true;
      };
      theme = {
        mgr = {
          preview_hovered.underline = false;

          folder_offset = [2 2 2 2];
          preview_offset = [2 2 2 2];

          border_symbol = " ";
        };
      };
      keymap.mgr.prepend_keymap = [
        {
          on = ["g" "m"];
          run = "cd ~/com.mojang";
          desc = "Go ~/com.mojang";
        }
        {
          on = ["g" "d"];
          run = "cd ~/Downloads";
          desc = "Go ~/Downloads";
        }
        {
          on = ["g" "v"];
          run = "cd ~/Movies";
          desc = "Go ~/Movies";
        }
        {
          on = ["g" "p"];
          run = "cd ~/Pictures";
          desc = "Go ~/Pictures";
        }

        {
          on = ["l"];
          run = "plugin smart-enter";
          desc = "Enter the child directory, or open the file";
        }
      ];
    };
  };
}
