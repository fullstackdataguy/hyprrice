-- rice3: look and feel only
-- ── General ───────────────────────────────────────────────────────────────
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(89b4faee)", "rgba(cba6f7ee)" }, angle = 45 },
            inactive_border = "rgba(31345088)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },
})

-- ── Decoration (Heavy frosted glass) ─────────────────────────────────────
hl.config({
    decoration = {
        rounding = 14,
        active_opacity = 0.92,
        inactive_opacity = 0.82,
        dim_inactive = true,
        dim_strength = 0.12,

        shadow = {
            enabled = true,
            range = 20,
            render_power = 2,
            color = "rgba(89b4fa18)",
        },

        blur = {
            enabled = true,
            size = 12,
            passes = 4,
            vibrancy = 0.3,
            noise = 0.015,
            contrast = 1.0,
            brightness = 1.05,
        },
    },
})

hl.config({ animations = { enabled = true } })
hl.curve("frost", { type = "bezier", points = { {0.3, 1.2}, {0.4, 1.0} } })
hl.curve("aurora", { type = "bezier", points = { {0.25, 1.0}, {0.5, 1.0} } })
hl.curve("drift", { type = "bezier", points = { {0.1, 0.9}, {0.2, 1.1} } })
hl.animation({ leaf = "windows", enabled = true, speed = 4.5, bezier = "frost", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3.5, bezier = "aurora", style = "popin 85%" })
hl.animation({ leaf = "fade", enabled = true, speed = 4.0, bezier = "aurora" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 3.5, bezier = "aurora" })
hl.animation({ leaf = "border", enabled = true, speed = 6.0, bezier = "frost" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 12.0, bezier = "drift", style = "loop" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5.0, bezier = "frost", style = "slidefade 20%" })
hl.window_rule({ match = { class = "^(cava)$" }, opacity = "0.85 0.75" })
hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.85 0.78" })
hl.window_rule({ match = { class = "^(Rofi)$" }, opacity = "0.80 0.75" })
