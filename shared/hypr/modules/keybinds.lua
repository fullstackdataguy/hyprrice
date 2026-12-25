local S = os.getenv("HOME") .. "/.config/hypr/scripts/"
local function run(keys, cmd, opts) hl.bind(keys, hl.dsp.exec_cmd(cmd), opts) end

run("SUPER + Q", "kitty")
run("SUPER + SHIFT + Q", "ghostty")
run("SUPER + D", "quickshell ipc call launcher toggle || qs ipc call launcher toggle")
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + SHIFT + E", hl.dsp.exit())
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + T", hl.dsp.layout("togglesplit")) -- was J, which clashed with focus down

for key, dir in pairs({ H = "left", J = "down", K = "up", L = "right" }) do
    hl.bind("SUPER + " .. key, hl.dsp.focus({ direction = dir }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ direction = dir }))
end
for i = 1, 9 do
    hl.bind("SUPER + " .. i, hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })

run("Print", S .. "screenshot.sh area")
run("SUPER + Print", S .. "screenshot.sh full")
local held = { locked = true, repeating = true }
run("XF86AudioRaiseVolume", S .. "volume.sh up", held)
run("XF86AudioLowerVolume", S .. "volume.sh down", held)
run("XF86AudioMute", S .. "volume.sh mute", { locked = true })
run("XF86MonBrightnessUp", S .. "brightness.sh up", held)
run("XF86MonBrightnessDown", S .. "brightness.sh down", held)
