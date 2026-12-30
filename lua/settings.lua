local colors = require("lua.colors")

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 5,
        border_size = 3,
        col = {
            active_border = colors.light_green,
            inactive_border = colors.mid_blue,
        },
        layout = "dwindle",
        snap = { enabled = true },
    },

    decoration = {
        rounding = 4,
        blur = { size = 6, passes = 3 },
        shadow = { enabled = false },
    },

    input = {
        follow_mouse = 2,
        float_switch_override_focus = 2,
    },

    group = {
        col = {
            border_active = colors.dark_green,
            border_inactive = colors.light_green,
            border_locked_active = colors.mid_green,
            border_locked_inactive = colors.dark_blue,
        },
        groupbar = {
            font_family = "Fira Sans",
            text_color = colors.dark_blue,
            col = {
                active = colors.dark_green,
                inactive = colors.light_green,
                locked_active = colors.mid_green,
                locked_inactive = colors.dark_blue,
            },
        },
    },

    misc = {
        font_family = "Fira Sans",
        splash_font_family = "Fira Sans",
        disable_hyprland_logo = true,
        col = { splash = colors.light_green },
        background_color = colors.dark_blue,
        enable_swallow = true,
        swallow_regex = "^(cachy-browser|firefox|nautilus|nemo|thunar|btrfs-assistant.)$",
        focus_on_activate = true,
        vrr = 2,
    },

    -- capitaine-cursors has no hyprcursor build; use the XCursor theme
    cursor = { enable_hyprcursor = false },

    render = { direct_scanout = true },

    binds = {
        allow_workspace_cycles = true,
        workspace_back_and_forth = true,
        workspace_center_on = 1,
        movefocus_cycles_fullscreen = true,
        window_direction_monitor_fallback = true,
    },

    dwindle = {
        preserve_split = true,
    },
})

hl.curve("overshot", { type = "bezier", points = { { 0.13, 0.99 }, { 0.29, 1.1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 4, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 5, bezier = "default" })
hl.animation({ leaf = "workspacesIn", enabled = true, speed = 6, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 6, bezier = "overshot", style = "slidefade 80%" })
