-- ============================================================================
-- Rice2: Forest — Keybindings
-- Identical functional bindings across all rices
-- ============================================================================

local SCRIPTS = os.getenv("HOME") .. "/.config/hypr/scripts"

-- ── Application Launchers ─────────────────────────────────────────────────
hl.bind("SUPER + Q",         hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + D",         hl.dsp.exec_cmd("quickshell ipc call launcher toggle || qs ipc call launcher toggle"))

-- ── Window Management ─────────────────────────────────────────────────────
hl.bind("SUPER + C",         hl.dsp.killactive())
hl.bind("SUPER + SHIFT + E", hl.dsp.exit())
hl.bind("SUPER + F",         hl.dsp.fullscreen(0))
hl.bind("SUPER + V",         hl.dsp.togglefloating())
hl.bind("SUPER + P",         hl.dsp.pseudo())
hl.bind("SUPER + J",         hl.dsp.togglesplit())

-- ── Focus Movement ───────────────────────────────────────────────────────
hl.bind("SUPER + h",         hl.dsp.movefocus("l"))
hl.bind("SUPER + l",         hl.dsp.movefocus("r"))
hl.bind("SUPER + k",         hl.dsp.movefocus("u"))
hl.bind("SUPER + j",         hl.dsp.movefocus("d"))

-- ── Window Movement ──────────────────────────────────────────────────────
hl.bind("SUPER + SHIFT + h", hl.dsp.movewindow("l"))
hl.bind("SUPER + SHIFT + l", hl.dsp.movewindow("r"))
hl.bind("SUPER + SHIFT + k", hl.dsp.movewindow("u"))
hl.bind("SUPER + SHIFT + j", hl.dsp.movewindow("d"))

-- ── Workspaces ───────────────────────────────────────────────────────────
for i = 1, 9 do
    hl.bind("SUPER + " .. i,         hl.dsp.workspace(i))
    hl.bind("SUPER + SHIFT + " .. i, hl.dsp.movetoworkspace(i))
end

-- ── Workspace Scroll ─────────────────────────────────────────────────────
hl.bind("SUPER + mouse_down", hl.dsp.workspace("e+1"))
hl.bind("SUPER + mouse_up",   hl.dsp.workspace("e-1"))

-- ── Mouse ────────────────────────────────────────────────────────────────
hl.bind("SUPER + mouse:272",  hl.dsp.movewindow())
hl.bind("SUPER + mouse:273",  hl.dsp.resizewindow())

-- ── Screenshots ──────────────────────────────────────────────────────────
hl.bind("Print",              hl.dsp.exec_cmd(SCRIPTS .. "/screenshot.sh area"))
hl.bind("SUPER + Print",     hl.dsp.exec_cmd(SCRIPTS .. "/screenshot.sh full"))

-- ── Volume ───────────────────────────────────────────────────────────────
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(SCRIPTS .. "/volume.sh up"),   { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(SCRIPTS .. "/volume.sh down"), { repeating = true, locked = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(SCRIPTS .. "/volume.sh mute"), { locked = true })

-- ── Brightness ───────────────────────────────────────────────────────────
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(SCRIPTS .. "/brightness.sh up"),   { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(SCRIPTS .. "/brightness.sh down"), { repeating = true, locked = true })
