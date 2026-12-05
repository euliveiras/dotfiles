local mods = { "ctrl", "alt", "cmd" }
local directions = { h = "focusWindowWest", j = "focusWindowSouth", k = "focusWindowNorth", l = "focusWindowEast" }

for key, direction in pairs(directions) do
    assert(hs.hotkey.bind(mods, key, function()
        local current = hs.window.focusedWindow()
        if not current then return end
        -- Consulte a ordem visível no momento da tecla, inclusive após mover uma janela de Space.
        local visible = hs.fnutils.filter(hs.window.orderedWindows(), function(w) return w:isStandard() end)
        current[direction](current, visible, true, true)
    end), "Atalho de foco indisponível: Ctrl+Option+Cmd+" .. key)
end
