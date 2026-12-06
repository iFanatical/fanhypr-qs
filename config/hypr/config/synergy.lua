-- Synergy (keyboard and mouse sharing between machines, built from source by
-- ~/projects/systems/synergy/synergy-core-3.9.1/install.sh into ~/.local):
-- starting it at login, and pausing and resuming it, for a laptop taken away
-- from the desk. Replaces Lan Mouse. On Wayland it goes through the
-- RemoteDesktop (client) and InputCapture (server) portals, which
-- xdg-desktop-portal-eis answers (config/xdg-desktop-portal/hyprland-portals.conf).
--
-- Only the GUI is started: in its tray it starts the core (server on
-- fanforge, client on fanelitebook) itself, because it remembers the core was
-- running when it last quit (gui/startCoreWithGui), and it starts hidden with
-- Settings -> "When the app starts: Send to background" (gui/autoHide). The
-- core dies with the GUI (it's started with PR_SET_PDEATHSIG), so pausing
-- stops the GUI; resuming starts it again, as user/autostart/<hostname>.lua
-- does at login, and the pause lasts until then.
--
-- A host opts in from user/autostart/<hostname>.lua (inside its
-- hyprland.start handler):
--
--     require("config/synergy").start()
--
-- and from user/keybindings/<hostname>.lua:
--
--     require("config/synergy").bind(mod .. " + SHIFT + M")

local M = {}

local notify = "notify-send -a Synergy -i com.symless.synergy"

M.command = table.concat({
    "if pgrep -x synergy >/dev/null; then",
    "  pkill -x synergy; pkill -x synergy-core;",
    "  " .. notify .. " 'Synergy paused' 'Keyboard and mouse sharing is off.';",
    "else",
    "  setsid -f synergy >/dev/null 2>&1 && " .. notify .. " 'Synergy resumed' 'Keyboard and mouse sharing is on.';",
    "fi",
}, " ")

-- The GUI at login, unless one is already running. It waits (up to 10 s)
-- until this session's WAYLAND_DISPLAY has reached the systemd user manager:
-- the portal is started from there, and a client core whose first portal
-- session fails quits rather than retrying. (graphical-session.target, which
-- the oxwc session waited for, never comes up under Hyprland.)
M.autostart = table.concat({
    "pgrep -x synergy >/dev/null ||",
    "{ if command -v systemctl >/dev/null; then",
    "for _ in $(seq 20); do",
    "systemctl --user show-environment 2>/dev/null | grep -qx \"WAYLAND_DISPLAY=$WAYLAND_DISPLAY\" && break;",
    "sleep 0.5; done;",
    "fi; exec synergy; }",
}, " ")

function M.start()
    hl.exec_cmd(M.autostart)
end

function M.toggle()
    hl.dispatch(hl.dsp.exec_cmd(M.command))
end

function M.bind(keys)
    hl.bind(keys, M.toggle)
end

return M
