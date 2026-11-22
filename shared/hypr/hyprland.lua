-- ============================================================================
-- HyprRice — Main Hyprland Lua Entrypoint
-- ~/.config/hypr/hyprland.lua
--
-- This file is the single entrypoint for Hyprland. It reads the active rice
-- from ~/.config/hypr/.current_rice and loads modular Lua configs via require.
-- ============================================================================

-- ── Determine active rice ─────────────────────────────────────────────────
local function read_file(path)
    local f = io.open(path, "r")
    if not f then return nil end
    local content = f:read("*a")
    f:close()
    return content and content:gsub("%s+", "") or nil
end

local current_rice = read_file(os.getenv("HOME") .. "/.config/hypr/.current_rice") or "rice1"
print("[HyprRice] Active rice: " .. current_rice)

-- ── Safe modular imports ──────────────────────────────────────────────────
local modules = {
    "modules.config",
    "modules.keybinds",
    "modules.windowrules",
    "modules.autostart",
    "modules.animations",
}

for _, mod in ipairs(modules) do
    local success, err = pcall(require, mod)
    if success then
        print("[HyprRice] Loaded: " .. mod)
    else
        print("[HyprRice] ERROR loading " .. mod .. ": " .. tostring(err))
    end
end

print("[HyprRice] Configuration loaded successfully.")
