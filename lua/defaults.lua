return {
    mod = "SUPER",
    terminal = "ghostty",
    file_manager = "nautilus",
    launcher = "rofi -show drun",
    screenshot = [[grim -g "$(slurp)" - | swappy -f -]],
    primary_monitor = "DP-1",
    secondary_monitor = "HDMI-A-1",
}
