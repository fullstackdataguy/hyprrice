hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    for _, cmd in ipairs({ "swww-daemon", "quickshell", "dunst", "hypridle",
                           "/usr/lib/polkit-kde-authentication-agent-1" }) do
        hl.exec_cmd(cmd)
    end
end)
