local defaults = require("lua.defaults")

local mod = defaults.mod
-- Pipes the new sink volume (0 when muted) into the wob.socket FIFO.
local function with_volume_bar(cmd)
    return cmd
        .. [[ && wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{printf "%d\n", /MUTED/ ? 0 : $2 * 100 + 0.5}' > "$XDG_RUNTIME_DIR/wob.sock"]]
end

local function set_gaps(gaps_in, gaps_out)
    return function()
        hl.config({ general = { gaps_in = gaps_in, gaps_out = gaps_out } })
    end
end

-- Apps and session
hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd(defaults.terminal .. " +new-window"), { description = "Open terminal" })
hl.bind(mod .. " + E", hl.dsp.exec_cmd(defaults.file_manager), { description = "Open file manager" })
hl.bind(mod .. " + SPACE", hl.dsp.exec_cmd(defaults.launcher), { description = "Open app launcher" })
hl.bind(mod .. " + A", hl.dsp.exec_cmd(defaults.screenshot), { description = "Screenshot selection" })
hl.bind(mod .. " + L", hl.dsp.exec_cmd("hyprlock"), { description = "Lock the screen" })
hl.bind(mod .. " + O", hl.dsp.exec_cmd("killall -SIGUSR2 waybar"), { description = "Reload Waybar" })
hl.bind(mod .. " + SHIFT + M", hl.dsp.exit(), { description = "Exit Hyprland" })

-- Window state
hl.bind(mod .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(mod .. " + V", hl.dsp.window.float(), { description = "Toggle floating" })
hl.bind(mod .. " + F", hl.dsp.window.fullscreen(), { description = "Toggle fullscreen" })
hl.bind(mod .. " + Y", hl.dsp.window.pin(), { description = "Pin window to all workspaces" })
hl.bind(mod .. " + J", hl.dsp.layout("togglesplit"), { description = "Toggle dwindle split" })
hl.bind(mod .. " + K", hl.dsp.group.toggle(), { description = "Toggle group" })
hl.bind(mod .. " + Tab", hl.dsp.group.next(), { description = "Next window in group" })

-- Gaps
hl.bind(mod .. " + SHIFT + G", set_gaps(3, 5), { description = "Restore default gaps" })
hl.bind(mod .. " + G", set_gaps(0, 0), { description = "Remove gaps" })

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(with_volume_bar("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+")), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(with_volume_bar("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(with_volume_bar("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s +5%"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"), { locked = true, repeating = true })

-- Focus, move and resize
local directions = {
    { arrow = "left", vim = "h", dir = "left", dx = -15, dy = 0 },
    { arrow = "right", vim = "l", dir = "right", dx = 15, dy = 0 },
    { arrow = "up", vim = "k", dir = "up", dx = 0, dy = -15 },
    { arrow = "down", vim = "j", dir = "down", dx = 0, dy = 15 },
}

for _, d in ipairs(directions) do
    local resize = hl.dsp.window.resize({ x = d.dx, y = d.dy, relative = true })
    hl.bind(mod .. " + " .. d.arrow, hl.dsp.focus({ direction = d.dir }), { description = "Focus " .. d.dir })
    hl.bind(mod .. " + SHIFT + " .. d.arrow, hl.dsp.window.move({ direction = d.dir }), { description = "Move window " .. d.dir })
    -- mod is required here because CTRL + SHIFT + arrows is word selection in editors
    for _, key in ipairs({ d.arrow, d.vim }) do
        hl.bind(mod .. " + CTRL + SHIFT + " .. key, resize, { description = "Resize " .. d.dir, repeating = true })
    end
end

hl.bind(mod .. " + R", hl.dsp.submap("resize"), { description = "Enter resize mode" })
hl.define_submap("resize", function()
    for _, d in ipairs(directions) do
        local resize = hl.dsp.window.resize({ x = d.dx, y = d.dy, relative = true })
        for _, key in ipairs({ d.arrow, d.vim }) do
            hl.bind(key, resize, { description = "Resize " .. d.dir, repeating = true })
        end
    end
    hl.bind("escape", hl.dsp.submap("reset"), { description = "Exit resize mode" })
end)

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Drag window" })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

-- Workspaces
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }), { description = "Switch to workspace " .. i })
    hl.bind(mod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i, follow = true }), { description = "Move window and follow to workspace " .. i })
    hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }), { description = "Move window silently to workspace " .. i })
end

hl.bind(mod .. " + CTRL + left", hl.dsp.window.move({ workspace = "-1", follow = true }), { description = "Move window to previous workspace" })
hl.bind(mod .. " + CTRL + right", hl.dsp.window.move({ workspace = "+1", follow = true }), { description = "Move window to next workspace" })
hl.bind(mod .. " + PERIOD", hl.dsp.focus({ workspace = "e+1" }), { description = "Next existing workspace" })
hl.bind(mod .. " + COMMA", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous existing workspace" })
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next existing workspace" })
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous existing workspace" })
hl.bind(mod .. " + slash", hl.dsp.focus({ workspace = "previous" }), { description = "Previous workspace" })

-- Special workspaces
hl.bind(mod .. " + minus", hl.dsp.window.move({ workspace = "special:special" }), { description = "Move window to special workspace" })
hl.bind(mod .. " + equal", hl.dsp.workspace.toggle_special("special"), { description = "Toggle special workspace" })
hl.bind(mod .. " + F1", hl.dsp.workspace.toggle_special("scratchpad"), { description = "Toggle scratchpad" })
hl.bind(mod .. " + ALT + SHIFT + F1", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }), { description = "Move window to scratchpad" })
