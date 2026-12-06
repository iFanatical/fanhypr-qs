local programs = require("user/programs")
local mod = "SUPER"

hl.bind(mod .. " + Return", hl.dsp.exec_cmd(programs.terminal))
hl.bind(mod .. " + SHIFT + C", hl.dsp.window.close())
hl.bind(mod .. " + SHIFT + BackSpace", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
-- Hyprland reloads on its own when a config file changes; this is for when
-- it didn't (a host file swapped in by link-config, say).
hl.bind(mod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd(programs.file_manager))
hl.bind(mod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))
-- Center the focused floating window on its monitor.
hl.bind(mod .. " + ALT + Space", hl.dsp.window.center())
hl.bind("ALT + P", hl.dsp.window.pseudo())
hl.bind(mod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
-- Next and previous window; on a scrolling workspace (config/scrolling.lua),
-- the column to the right and left, which scrolls it into view.
local scrolling = require("config/scrolling")
hl.bind(mod .. " + J", function()
    hl.dispatch(scrolling.active() and hl.dsp.focus({ direction = "right" }) or hl.dsp.layout("cyclenext"))
end)
hl.bind(mod .. " + K", function()
    hl.dispatch(scrolling.active() and hl.dsp.focus({ direction = "left" }) or hl.dsp.layout("cycleprev"))
end)
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.swap({ next = true }))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.swap({ prev = true }))
-- More and fewer windows in the master area (master layout).
hl.bind(mod .. " + I", hl.dsp.layout("addmaster"))
hl.bind(mod .. " + O", hl.dsp.layout("removemaster"))
hl.bind(mod .. " + COMMA", hl.dsp.focus({ monitor = "-1" }))
hl.bind(mod .. " + PERIOD", hl.dsp.focus({ monitor = "+1" }))
hl.bind(mod .. " + SHIFT + COMMA", hl.dsp.window.move({ monitor = "-1", follow = false }))
hl.bind(mod .. " + SHIFT + PERIOD", hl.dsp.window.move({ monitor = "+1", follow = false }))

hl.bind(mod .. " + SHIFT + L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }), { repeating = true })
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
-- Up and down on Alt: Mod+Shift+J/K swap windows.
hl.bind(mod .. " + ALT + J", hl.dsp.window.resize({ x = 0, y = 10, relative = true }), { repeating = true })
hl.bind(mod .. " + ALT + K", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })

-- Per-monitor workspaces where the host's config/workspaces file turns them
-- on (config/monitor_workspaces.lua); otherwise Mod+1-5 are workspaces 1-5
-- and Alt+1-5 are 6-10.
local monitor_workspaces = require("config/monitor_workspaces")
if monitor_workspaces.enabled then
    monitor_workspaces.bind(mod)
    -- The focused monitor's next and previous occupied workspace.
    hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "m+1" }))
    hl.bind(mod .. " + SHIFT + Tab", hl.dsp.focus({ workspace = "m-1" }))
else
    for key = 1, 5 do
        hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = key }))
        hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = key, follow = false }))

        hl.bind("ALT + " .. key, hl.dsp.focus({ workspace = key + 5 }))
        hl.bind("ALT + SHIFT + " .. key, hl.dsp.window.move({ workspace = key + 5, follow = false }))
    end

    hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
    -- The next and previous occupied workspace.
    hl.bind(mod .. " + Tab", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mod .. " + SHIFT + Tab", hl.dsp.focus({ workspace = "e-1" }))
end

local shell = programs.shell .. " ipc call "
hl.bind(mod .. " + SHIFT + W", hl.dsp.exec_cmd(shell .. "menu toggle"))
hl.bind(mod .. " + Space", hl.dsp.exec_cmd(shell .. "launcher toggle"))
hl.bind(mod .. " + R", hl.dsp.exec_cmd(shell .. "runner toggle"))
-- The prompt: run a typed command (a binary on $PATH and its arguments).
hl.bind("CTRL + " .. mod .. " + Space", hl.dsp.exec_cmd(shell .. "prompt toggle"))
hl.bind("ALT + V", hl.dsp.exec_cmd(shell .. "vpn tun1 toggle"))
hl.bind("ALT + SHIFT + V", hl.dsp.exec_cmd(shell .. "vpn tun2 toggle"))
hl.bind("ALT + N", hl.dsp.exec_cmd(shell .. "notifications toggle-dnd"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd(shell .. "wallpaper toggle"))
hl.bind(mod .. " + Semicolon", hl.dsp.exec_cmd(shell .. "emoji toggle"))
-- The shell's lock screen (ext-session-lock); lock on idle and before
-- sleep are Control Panel > Screen lock.
hl.bind(mod .. " + L", hl.dsp.exec_cmd(shell .. "lock now"))

hl.bind(mod .. " + SHIFT + code:20", hl.dsp.exec_cmd("alacritty-opacity --opacdown"))
hl.bind(mod .. " + SHIFT + code:21", hl.dsp.exec_cmd("alacritty-opacity --opacup"))

-- Colour picker: click a pixel, its #rrggbb goes to the clipboard.
hl.bind("ALT + C", hl.dsp.exec_cmd(shell .. "picker pick"))

hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(mod .. " + T", function()
    hl.dispatch(hl.dsp.exec_cmd("pgrep -x tokyo-music-tui >/dev/null || " .. programs.tokyo_music))
    hl.dispatch(hl.dsp.workspace.toggle_special("tokyo_music"))
end)
hl.bind(mod .. " + SHIFT + T", hl.dsp.window.move({ workspace = "special:tokyo_music", follow = false }))

hl.bind(mod .. " + B", hl.dsp.exec_cmd(programs.browser))
hl.bind(mod .. " + ALT + B", hl.dsp.exec_cmd(programs.browser_alt))
hl.bind(mod .. " + SHIFT + P", hl.dsp.exec_cmd("fanshell-qs-restart"))
hl.bind(mod .. " + P", hl.dsp.exec_cmd("pavucontrol"))

hl.bind("Print", hl.dsp.exec_cmd(programs.screenshot_region))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(programs.screenshot_output))
hl.bind("CTRL + Print", hl.dsp.exec_cmd(programs.screenshot_screen))

hl.bind("CTRL + ALT + Tab", hl.dsp.exec_cmd(programs.screenshot_region))
hl.bind("CTRL + SHIFT + ALT + Tab", hl.dsp.exec_cmd(programs.screenshot_output))

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(shell .. "media play-pause"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(shell .. "media play-pause"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(shell .. "media next"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(shell .. "media previous"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(programs.volume_up))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(programs.volume_down))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(programs.volume_mute))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(programs.microphone_mute))

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(programs.brightness_up))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(programs.brightness_down))
hl.bind(mod .. " + F1", hl.dsp.exec_cmd(programs.monitor_brightness_up))
hl.bind(mod .. " + F2", hl.dsp.exec_cmd(programs.monitor_brightness_down))
