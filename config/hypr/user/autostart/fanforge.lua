hl.on("hyprland.start", function()
    -- Sunshine, so Moonlight on the laptops can stream this desktop. Started
    -- here because graphical-session.target never comes up under Hyprland,
    -- and with linger on, a default.target unit would start at boot, before
    -- there is a desktop.
    hl.exec_cmd("systemctl --user start app-dev.lizardbyte.app.Sunshine.service")

    -- In their trays, as under oxwc.
    hl.exec_cmd("steam -silent")
    hl.exec_cmd("remmina -i")
    hl.exec_cmd("heroic-run")
    hl.exec_cmd("virt-manager --show-systray")
    hl.exec_cmd("discord --start-minimized")

    -- GPU Screen Recorder's overlay and replay daemon: this machine only.
    hl.exec_cmd("gsr-ui launch-daemon")

    -- Synergy, sharing this keyboard and mouse with fanelitebook (the
    -- server here); see config/synergy.lua.
    require("config/synergy").start()
end)
