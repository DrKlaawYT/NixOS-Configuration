{ pkgs, ... }:

{
  xdg.configFile."xremap/config".text = ''
    keymap:
      - remap:
          Alt-Backspace: [Ctrl+Backspace]
          Super_L-Backspace: [home, Shift-End, Backspace]
          Super_R-Backspace: [home, Shift-End, Backspace]
  '';

  environment.systemPackages = with pkgs; [
    xremap
  ];
}
