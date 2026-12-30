{ pkgs, ... }:

{
  home.packages = [
    pkgs.wl-clipboard
  ];

  programs.yazi = {
    enable = true;
    enableZshIntegration = true;

    plugins = {
      clipboard = pkgs.yaziPlugins.clipboard;
    };

    keymap = {
      mgr.prepend_keymap = [
        {
          on = "y";
          run = [
            "yank"
            "plugin clipboard -- --action=copy"
          ];
          desc = "Yank to system clipboard";
        }
        {
          on = "<C-p>";
          run = "plugin clipboard -- --action=paste";
          desc = "Paste from system clipboard";
        }
      ];
    };
  };
}
