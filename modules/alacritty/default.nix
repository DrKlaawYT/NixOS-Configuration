{ config, ... }:

{
  programs.alacritty = {
    enable = true;
  };

  xdg.configFile."alacritty/alacritty.toml".text = ''
    [general]
    working_directory = "${config.home.homeDirectory}"
    live_config_reload = true

    [env]
    TERM = "xterm-256color"
    WINIT_X11_SCALE_FACTOR = "1.0"

    [window]
    dimensions = { columns = 100, lines = 30 }
    padding = { x = 12, y = 12 }
    dynamic_padding = false
    decorations = "Full"
    opacity = 0.8
    title = "Alacritty@CachyOS"
    dynamic_title = false
    class = { instance = "Alacritty", general = "Alacritty" }
    decorations_theme_variant = "Dark"

    [scrolling]
    history = 10000
    multiplier = 3

    [font]
    normal = { family = "JetBrainsMono Nerd Font", style = "Regular" }
    bold = { family = "JetBrainsMono Nerd Font", style = "Bold" }
    italic = { family = "JetBrainsMono Nerd Font", style = "Italic" }
    bold_italic = { family = "JetBrainsMono Nerd Font", style = "Bold Italic" }
    size = 12.0

    [colors]
    draw_bold_text_with_bright_colors = true
    transparent_background_colors = true
    selection = { text = "#cdd6f4", background = "#626880" }

    [colors.primary]
    background = "#000000"
    foreground = "#cdd6f4"

    [colors.normal]
    black = "#11111b"
    red = "#f38ba8"
    green = "#a6e3a1"
    yellow = "#f9e2af"
    blue = "#89b4fa"
    magenta = "#b4befe"
    cyan = "#89dceb"
    white = "#cdd6f4"

    [colors.bright]
    black = "#11111b"
    red = "#f38ba8"
    green = "#a6e3a1"
    yellow = "#f9e2af"
    blue = "#89b4fa"
    magenta = "#b4befe"
    cyan = "#89dceb"
    white = "#cdd6f4"

    [selection]
    semantic_escape_chars = ",│`|:\"' ()[]{}<>\t"
    save_to_clipboard = true

    [cursor]
    style = { shape = "Underline", blinking = "Off" }
    unfocused_hollow = true
    thickness = 0.15

    [mouse]
    hide_when_typing = true
    bindings = [
      { mouse = "Middle", action = "PasteSelection" },
    ]

    [keyboard]
    bindings = [
      { key = "Paste", action = "Paste" },
      { key = "Copy", action = "Copy" },
      { key = "L", mods = "Control", action = "ClearLogNotice" },
      { key = "L", mods = "Control", mode = "~Vi|~Search", chars = "\u000c" },
      { key = "PageUp", mods = "Shift", mode = "~Alt", action = "ScrollPageUp" },
      { key = "PageDown", mods = "Shift", mode = "~Alt", action = "ScrollPageDown" },
      { key = "Home", mods = "Shift", mode = "~Alt", action = "ScrollToTop" },
      { key = "End", mods = "Shift", mode = "~Alt", action = "ScrollToBottom" },
      { key = "V", mods = "Control|Shift", mode = "~Vi", action = "Paste" },
      { key = "C", mods = "Control|Shift", action = "Copy" },
      { key = "F", mods = "Control|Shift", mode = "~Search", action = "SearchForward" },
      { key = "B", mods = "Control|Shift", mode = "~Search", action = "SearchBackward" },
      { key = "C", mods = "Control|Shift", mode = "Vi", action = "ClearSelection" },
      { key = "0", mods = "Control", action = "ResetFontSize" },
    ]
  '';
}
