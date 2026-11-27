{ pkgs, ... }:

{
  xdg.configFile."xremap/config".text = ''
    keymap:
      - remap:
          Alt-Backspace: [Ctrl+Backspace]
          Super_L-Backspace: [home, Shift-End, Backspace]
          Super_R-Backspace: [home, Shift-End, Backspace]
  '';

  home.packages = with pkgs; [
    xremap
  ];
}
