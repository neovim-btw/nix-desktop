{ config, pkgs, lib, nixvim, username, ... }:

{
  home-manager.users.${username} = {
    imports = [ nixvim.homeModules.nixvim ];

    programs.nixvim = {
      enable = true;

      opts = {
        number = true;
        clipboard = "unnamedplus";
      };

      colorschemes.gruvbox = {
        enable = true;
        settings = {
          contrast_dark = "hard";
          transparent_mode = true;
        };
      };

      plugins = {
        treesitter = {
          enable = true;
          settings = {
            highlight.enable = true;
            indent.enable = true;
          };
        };

        lsp = {
          enable = true;
          servers = {
            nil_ls.enable = true;
            pyright.enable = true;
            lua_ls.enable = true;
            rust_analyzer = {
              enable = true;
              installCargo = false;
              installRustc = false;
            };
          };
        };

        cmp = {
          enable = true;
          autoEnableSources = true;
          settings = {
            sources = [
              { name = "nvim_lsp"; }
              { name = "path"; }
              { name = "buffer"; }
            ];
          };
        };
      };
    };
  };
}
