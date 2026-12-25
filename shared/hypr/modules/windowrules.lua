local function rule(match, effects) effects.match = match; hl.window_rule(effects) end
for _, c in ipairs({ "pavucontrol", "blueman-manager", "nm-connection-editor", "thunar", "nemo",
                     "pcmanfm", "file-roller", "org.kde.polkit-kde-authentication-agent-1" }) do
    rule({ class = "^(" .. c .. ")$" }, { float = true })
end
rule({ class = "^(cava)$" }, { float = true, center = true, size = "800 400" })
for _, t in ipairs({ "Open File", "Save File", "Open Folder" }) do
    rule({ title = "^(" .. t .. ")$" }, { float = true, center = true })
end
rule({ title = "^(Confirm)$" }, { float = true })
