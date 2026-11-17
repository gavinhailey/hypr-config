local colors = require("lua.colors")
local defaults = require("lua.defaults")

hl.window_rule({
    match = { class = "^(org\\.pulseaudio\\.pavucontrol|CachyOSHello|zenity|hyprpolkitagent)$" },
    float = true,
})
hl.window_rule({
    match = { class = "^(xdg-desktop-portal-|polkit-gnome-authentication-agent-1|org\\.kde\\.polkit-kde-authentication-agent-1)" },
    float = true,
})
hl.window_rule({
    match = { class = "^$", title = "^(Picture in picture|Save File|Open File|Steam - Self Updater)$" },
    float = true,
})
hl.window_rule({
    match = { title = "^(Picture-in-Picture)$" },
    float = true,
    size = { 960, 540 },
})
hl.window_rule({
    match = { class = "^(imv|termfloat)$" },
    float = true,
    size = { 960, 540 },
})

hl.window_rule({ match = { class = "^(discord)$" }, opacity = "0.96" })
hl.window_rule({ match = { class = "^(Alacritty)$" }, animation = "slide right" })
hl.window_rule({ match = { class = "^(firefox)$" }, no_blur = true })

hl.window_rule({
    match = { float = true },
    border_size = 2,
    border_color = colors.light_blue,
    rounding = 8,
})

hl.workspace_rule({ workspace = "1", monitor = defaults.primary_monitor, default = true })
hl.workspace_rule({ workspace = "4", monitor = defaults.secondary_monitor, default = true })
hl.workspace_rule({ workspace = "r[1-3]", monitor = defaults.primary_monitor })
hl.workspace_rule({ workspace = "r[4-7]", monitor = defaults.secondary_monitor })
hl.workspace_rule({ workspace = "s[true]", gaps_out = { top = 144, right = 256, bottom = 144, left = 256 } }) -- replaces dwindle.special_scale_factor = 0.8 at 2560x1440

hl.layer_rule({ match = { namespace = "logout_dialog" }, animation = "slide top" })
hl.layer_rule({ match = { namespace = "waybar" }, animation = "slide down", blur = true })
hl.layer_rule({ match = { namespace = "wallpaper" }, animation = "fade 50%" })
hl.layer_rule({ match = { namespace = "rofi" }, blur = true, ignore_alpha = 0.1 })
