hl.on("hyprland.start", function()
    -- In their trays, as under oxwc.
    hl.exec_cmd("remmina -i")
    hl.exec_cmd("discord --start-minimized")

    -- Synergy, taking fanforge's keyboard and mouse (the client here); see
    -- config/synergy.lua.
    require("config/synergy").start()
end)
