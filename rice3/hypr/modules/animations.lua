-- ============================================================================
-- Rice3: Arctic — Animations (Ethereal)
-- Dreamy, floaty, with gentle overshoot — aurora borealis feel
-- ============================================================================

hl.config({
    animations = {
        enabled = true,

        bezier = {
            { name = "frost",  points = { 0.3, 1.2, 0.4, 1.0 } },
            { name = "aurora", points = { 0.25, 1.0, 0.5, 1.0 } },
            { name = "drift",  points = { 0.1, 0.9, 0.2, 1.1 } },
        },

        animation = {
            { name = "windows",     bezier = "frost",  duration_ms = 450, style = "popin 85%" },
            { name = "windowsOut",  bezier = "aurora", duration_ms = 350, style = "popin 85%" },
            { name = "fade",        bezier = "aurora", duration_ms = 400 },
            { name = "fadeOut",     bezier = "aurora", duration_ms = 350 },
            { name = "border",      bezier = "frost",  duration_ms = 600 },
            { name = "borderangle", bezier = "drift",  duration_ms = 1200, style = "loop" },
            { name = "workspaces",  bezier = "frost",  duration_ms = 500, style = "slidefade 20%" },
        },
    },
})
