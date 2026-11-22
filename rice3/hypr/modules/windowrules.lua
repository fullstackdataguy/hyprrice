-- ============================================================================
-- Rice3: Arctic — Window Rules
-- Heavy transparency for frosted glass effect
-- ============================================================================

-- ── Float rules ───────────────────────────────────────────────────────────
hl.addWindowRule({ class = "pavucontrol",           rule = "float" })
hl.addWindowRule({ class = "blueman-manager",       rule = "float" })
hl.addWindowRule({ class = "nm-connection-editor",  rule = "float" })
hl.addWindowRule({ class = "thunar",                rule = "float" })
hl.addWindowRule({ class = "nemo",                  rule = "float" })
hl.addWindowRule({ class = "pcmanfm",               rule = "float" })
hl.addWindowRule({ class = "file-roller",           rule = "float" })
hl.addWindowRule({ class = "org.kde.polkit-kde-authentication-agent-1", rule = "float" })

-- ── CAVA ─────────────────────────────────────────────────────────────────
hl.addWindowRule({ class = "cava",   rule = "float" })
hl.addWindowRule({ class = "cava",   rule = "center" })
hl.addWindowRule({ class = "cava",   rule = "size 800 400" })
hl.addWindowRule({ class = "cava",   rule = "opacity 0.85 0.75" })

-- ── Dialogs ──────────────────────────────────────────────────────────────
hl.addWindowRule({ title = "Open File",    rule = "float" })
hl.addWindowRule({ title = "Open File",    rule = "center" })
hl.addWindowRule({ title = "Save File",    rule = "float" })
hl.addWindowRule({ title = "Save File",    rule = "center" })
hl.addWindowRule({ title = "Open Folder",  rule = "float" })
hl.addWindowRule({ title = "Open Folder",  rule = "center" })
hl.addWindowRule({ title = "Confirm",      rule = "float" })

-- ── Opacity (heavy transparency for frosted glass aesthetic) ─────────────
hl.addWindowRule({ class = "kitty",  rule = "opacity 0.85 0.78" })
hl.addWindowRule({ class = "Rofi",   rule = "opacity 0.80 0.75" })
