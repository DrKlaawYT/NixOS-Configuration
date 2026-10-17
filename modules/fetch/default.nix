{ pkgs, ... }:

{
  programs.fetch = {
    enable = true;
    labelColor = "red";
    info = [
      "host"
      "kernel"
      "uptime"
      "shell"
      "wm"
      "font"
      "terminal"
      "cpu"
      "gpu"
      "memory"
      "swap"
      "disk"
      "ip"
      "battery"
      "locale"
      "colors"
    ];
    speed = 1.0;
    spin = "xy";
  };
}
