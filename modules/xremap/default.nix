{ pkgs, ... }:

{
  xdg.configFile."xremap/config".text = ''
    keymap:
      - name: default
        remap:
          Alt-Backspace: [C-Backspace]
          Super_L-Backspace: [Home, S-End, Backspace]
          Super_R-Backspace: [Home, S-End, Backspace]
  '';

  home.packages = with pkgs; [
    xremap
  ];
}
