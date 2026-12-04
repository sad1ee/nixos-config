{
  nvf,
  pkgs,
  ...
}: {
  imports = [nvf.homeModules.default];

  programs.nvf = {
    enable = true;

    settings.vim = {
      viAlias = true;
      vimAlias = true;

      options = {
        expandtab = true;
        tabstop = 2;
        shiftwidth = 2;
      };

      theme = {
        enable = true;
        name = "rose-pine";
        style = "moon";
        transparent = true;
      };

      spellcheck = {
        enable = false;
        programmingWordlist.enable = true;
        languages = [
          "en"
          "de"
        ];
      };

      languages = {
        enableFormat = true;
        enableTreesitter = true;
        enableExtraDiagnostics = true;

        nix.enable = true;
        bash.enable = true;
        docker.enable = false; # BUG: fix the build error
        python.enable = true;
        jinja.enable = true;
        env.enable = true;
        json.enable = true;
        yaml.enable = true;
        toml.enable = true;
        markdown.enable = true;
      };

      clipboard = {
        enable = true; # FIX: currently not interacting with clipboard manager
        providers.wl-copy.enable = true;
      };
      searchCase = "smart";
      hideSearchHighlight = true;
      git.enable = true; # TODO: setup binds / learn
      lsp = {
        enable = true;
        formatOnSave = true; # NOTE: Difference from plugins handling it?
        inlayHints.enable = true;
        lightbulb.enable = true;
        trouble.enable = true;
      };

      # Helpers for learning and improvement
      binds.cheatsheet.enable = true;
      binds.hardtime-nvim.enable = true;
      binds.whichKey.enable = true;

      # Editor
      autocomplete.nvim-cmp = {
        enable = true;
        mappings = {
          next = "<c-n>";
          previous = "<c-p>";
        };
      };
      autopairs.nvim-autopairs.enable = true;
      comments.comment-nvim.enable = true;
      utility.undotree.enable = true;
      utility.surround.enable = true;
      notes.todo-comments.enable = true;
      # utility.yanky-nvim.enable = true; # binds

      # UI
      statusline.lualine.enable = true;
      tabline.nvimBufferline = {
        enable = true;
        mappings = {
          closeCurrent = "<leader>bd";
          cycleNext = "<c-l>";
          cyclePrevious = "<c-h>";
        };
      };
      ui.borders.plugins.nvim-cmp.enable = true;
      ui.borders.plugins.which-key.enable = true;
      ui.noice = {
        enable = true;
        setupOpts.presets = {
          bottom_search = false;
          command_palette = true;
        };
      };
      visuals.nvim-web-devicons.enable = true;
      notify.nvim-notify.enable = true;
      notify.nvim-notify.setupOpts.timeout = 10000;
      visuals.blink-indent.enable = true;

      telescope = {
        enable = true;
        extensions = [
          {
            name = "fzf";
            packages = [pkgs.vimPlugins.telescope-fzf-native-nvim];
            setup = {
              fzf = {
                fuzzy = true;
                case_mode = "smart_case";
              };
            };
          }
        ];
        mappings = {
          findFiles = "<leader>ff";
          buffers = "<leader>fb";
          gitBranches = "<leader>gb";
          gitCommits = "<leader>gc";
          liveGrep = "<leader>fg";
        };
      };

      # filetree.nvimTree = {
      #   enable = true;
      #   mappings = {
      #     toggle = "<leader>e";
      #     focus = "<leader>ef";
      #     findFile = "<leader>es";
      #     refresh = "<leader>er";
      #   };
      # };

      # KEYMAPS
      globals = {
        mapleader = " ";
        maplocalleader = ",";
      };

      keymaps = [
        {
          key = "<leader>u";
          mode = ["n"];
          action = ":UndotreeToggle<CR>";
          silent = true;
          desc = "Toggle undotree";
        }
        {
          key = "<leader>nd";
          mode = ["n"];
          action = ":NoiceDismiss<CR>";
          silent = true;
          desc = "Dismiss notifications";
        }
        {
          key = "<C-t>";
          mode = ["n"];
          action = ":Trouble<CR>";
          silent = true;
          desc = "Open Trouble";
        }
        # {
        #   key = "<leader>rn";
        #   mode = ["n"];
        #   action = ":lua vim.lsp.buf.rename()<CR>";
        #   silent = true;
        #   desc = "LSP Rename";
        # }
        # {
        #   key = "<leader>ca";
        #   mode = ["n"];
        #   action = ":lua vim.lsp.buf.code_action()<CR>";
        #   silent = true;
        #   desc = "Code Action";
        # }
        # {
        #   key = "<leader>gd";
        #   mode = ["n"];
        #   action = ":lua vim.lsp.buf.definition()<CR>";
        #   silent = true;
        #   desc = "Go to Definition";
        # }
        # {
        #   key = "<leader>gr";
        #   mode = ["n"];
        #   action = ":lua vim.lsp.buf.references()<CR>";
        #   silent = true;
        #   desc = "References";
        # }
        # {
        #   key = "<leader>gi";
        #   mode = ["n"];
        #   action = ":lua vim.lsp.buf.implementation()<CR>";
        #   silent = true;
        #   desc = "Implementation";
        # }
      ];
    };
  };
}
