{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # telescope dependencies
    ripgrep
    fd
    fzf

    # language servers
    lua-language-server
    nil
    rust-analyzer
    clang-tools
    pyright

    # formatters
    nixpkgs-fmt
    stylua

    # linters
    statix
    deadnix
    markdownlint-cli
    clippy

    nodejs
  ];

  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };

  xdg.configFile = {
    "nvim/init.lua".source = ./config/init.lua;
    "nvim/lazy-lock.json".source = ./config/lazy-lock.json;
    "nvim/stylua.toml".source = ./config/stylua.toml;
    "nvim/lua/config/autocmds.lua".source = ./config/lua/config/autocmds.lua;
    "nvim/lua/config/keymaps.lua".source = ./config/lua/config/keymaps.lua;
    "nvim/lua/config/lazy.lua".source = ./config/lua/config/lazy.lua;
    "nvim/lua/config/options.lua".source = ./config/lua/config/options.lua;
    "nvim/lua/plugins/autopairs.lua".source = ./config/lua/plugins/autopairs.lua;
    "nvim/lua/plugins/dbg.lua".source = ./config/lua/plugins/dbg.lua;
    "nvim/lua/plugins/git.lua".source = ./config/lua/plugins/git.lua;
    "nvim/lua/plugins/indent_line.lua".source = ./config/lua/plugins/indent_line.lua;
    "nvim/lua/plugins/lint.lua".source = ./config/lua/plugins/lint.lua;
    "nvim/lua/plugins/neotree.lua".source = ./config/lua/plugins/neotree.lua;
    "nvim/lua/plugins/core.lua".source = ./config/lua/plugins/core.lua;
  };
}
