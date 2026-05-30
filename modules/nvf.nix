{ config, pkgs, inputs, ... }:
{
  imports = [ inputs.nvf.homeManagerModules.default ];

  programs.nvf = {
    enable = true;

    settings = {
      vim = {
        options = {
          number = true;
          relativenumber = true;
          clipboard = "unnamedplus";
          termguicolors = true;
        };

        statusline.lualine = {
          enable = true;
          activeSection = {
            a = ['' { "mode" } ''];
            b = ['' { "branch" } ''];
            c = ['' {} ''];
            x = ['' { "filetype" } ''];
            y = ['' { "progress" } ''];
            z = ['' { "location" } ''];
          };
          
          componentSeparator.left = "";
          componentSeparator.right = "";
          sectionSeparator.left = "";
          sectionSeparator.right = "";

          refresh = {
            statusline = 100;
            tabline = 100;
            winbar = 100;
          };
        };

        filetree.neo-tree.enable = true;
        autocomplete.blink-cmp.enable = true;
        telescope.enable = true;
        treesitter.enable = true;
        lsp.enable = true;
        autopairs.nvim-autopairs.enable = true;
        dashboard.alpha.enable = true;

        languages = {
          css.enable = true;
          docker.enable = true;
          html.enable = true;
          jinja.enable = true;
          json.enable = true;
          lua.enable = true;
          markdown.enable = true;
          nix.enable = true;
          python.enable = true;
          rust.enable = true;
          typescript.enable = true;
          sql.enable = true;
          toml.enable = true;
        };

        extraPlugins = {
          kanagawa = {
            package = pkgs.vimPlugins.kanagawa-nvim;
            setup = ''
              require("kanagawa").setup({
                theme = "wave",
                transparent = true,
              })
              vim.cmd("colorscheme kanagawa")
            '';
          };
        };
        keymaps = [
            
        ];
      };
    };
  };
}


