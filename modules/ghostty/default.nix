{ pkgs, ... }:

{
  xdg.configFile."ghostty/config".text = ''
    working-directory = home
    window-padding-x = 12
    window-padding-y = 12
    window-inherit-working-directory = false
    tab-inherit-working-directory = false
    split-inherit-working-directory = false
    confirm-close-surface = false
    font-family = JetBrainsMono Nerd Font
    font-size = 12
    cursor-style = underline
    cursor-style-blink = false
    background-opacity = 0.8
    background-opacity-cells = true
    title = Ghostty@CachyOS
    theme = Catppuccin Mocha

    background = #000000
    foreground = #cdd6f4
    palette = 0=#11111b
    palette = 1=#f38ba8
    palette = 2=#a6e3a1
    palette = 3=#f9e2af
    palette = 4=#89b4fa
    palette = 5=#b4befe
    palette = 6=#89dceb
    palette = 7=#cdd6f4
    palette = 8=#11111b
    palette = 9=#f38ba8
    palette = 10=#a6e3a1
    palette = 11=#f9e2af
    palette = 12=#89b4fa
    palette = 13=#b4befe
    palette = 14=#89dceb
    palette = 15=#cdd6f4

    selection-foreground = #cdd6f4
    selection-background = #626880
    selection-word-chars = ,│`|:\"' ()[]{}<>\t
    copy-on-select = clipboard
    mouse-hide-while-typing = true

    keybind = ctrl+shift+v=paste_from_clipboard
    keybind = ctrl+shift+c=copy_to_clipboard
    keybind = ctrl+l=clear_screen
    keybind = shift+page_up=scroll_page_up
    keybind = shift+page_down=scroll_page_down
    keybind = shift+home=scroll_to_top
    keybind = shift+end=scroll_to_bottom
    keybind = ctrl+shift+f=start_search
    keybind = ctrl+shift+b=search_selection
    keybind = ctrl+0=reset_font_size
  '';
}
