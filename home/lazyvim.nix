{lazyvim, ...}: {
  imports = [lazyvim.homeManagerModules.default];

  programs.neovim.enable = true;
  programs.lazyvim = {
    enable = true;

    extras = {
      lang.nix = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.python = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.ansible = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.docker = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.json = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.markdown = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.sql = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.yaml = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      lang.toml = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
      coding.mini-surround.enable = true;
      coding.yanky.enable = true;
      util.dot.enable = true;
    };

    # extraPackages = with pkgs; [
    #   ripgrep
    #   fd
    # ];

    config = {
      options = ''
        vim.g.maplocalleader = ","

        vim.filetype.add({
          filename = {
            ["docker-compose.yml"] = "yaml.docker-compose",
            ["docker-compose.yaml"] = "yaml.docker-compose",
            ["compose.yml"] = "yaml.docker-compose",
            ["compose.yaml"] = "yaml.docker-compose",
            ["compose.yaml.j2"] = "yaml.docker-compose",
            ["compose.yml.j2"] = "yaml.docker-compose",
            ["include.yaml.j2"] = "yaml.docker-compose",
            ["include.yml.j2"] = "yaml.docker-compose",
          },
        })
      '';

      keymaps = ''
        vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
      '';

      autocmds = ''
        vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
          pattern = "*.yml.j2",
          command = "setlocal filetype=yaml",
        })

        vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
          pattern = "*.yaml.j2",
          command = "setlocal filetype=yaml",
        })

        vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
          pattern = "*.compose.yml.j2",
          command = "setlocal filetype=yaml.docker-compose",
        })

        vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
          pattern = "*.compose.yml",
          command = "setlocal filetype=yaml.docker-compose",
        })
      '';
    };

    plugins = {
      colorscheme = ''
        return {
          "rose-pine/neovim",
          name = "rose-pine",
          config = function()
            vim.cmd("colorscheme rose-pine-moon")
          end
        }
      '';
    };
  };
}
