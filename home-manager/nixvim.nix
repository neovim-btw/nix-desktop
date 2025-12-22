{ config, pkgs, ... }:

{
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
          nil_ls.enable = true;  # Nix LSP
          pyright.enable = true;  # Python
          lua_ls.enable = true;   # Lua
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
}
