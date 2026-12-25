local mods = { "ctrl", "alt", "cmd" }
local directions = { h = "focusWindowWest", j = "focusWindowSouth", k = "focusWindowNorth", l = "focusWindowEast" }

local function focus(direction)
    local current = hs.window.focusedWindow()
    if not current then return end
    -- Consulte a ordem visível no momento da tecla, inclusive após mover uma janela de Space.
    local visible = hs.fnutils.filter(hs.window.orderedWindows(), function(w) return w:isStandard() end)
    current[direction](current, visible, true, true)
end

-- Preserve os atalhos originais.
for key, direction in pairs(directions) do
    assert(hs.hotkey.bind(mods, key, function() focus(direction) end),
        "Atalho de foco indisponível: Ctrl+Option+Cmd+" .. key)
end

local placements = { h = "left-half", j = "bottom-half", k = "top-half", l = "right-half" }
local event = hs.eventtap.event
local masks = event.rawFlagMasks
local captured = {}

local function hasFlag(raw, mask)
    return mask and math.floor(raw / mask) % 2 == 1
end

local function rectangle(action)
    hs.task.new("/usr/bin/open", nil, {"-g", "rectangle://execute-action?name=" .. action}):start()
end

-- Apenas Option esquerdo + HJKL/Enter; nenhuma tecla é registrada.
-- O Option direito e combinações com Ctrl/Cmd passam intactos.
windowShortcutTap = hs.eventtap.new({event.types.keyDown, event.types.keyUp}, function(e)
    local code = e:getKeyCode()
    if e:getType() == event.types.keyUp then
        if captured[code] then captured[code] = nil; return true end
        return false
    end
    local key = hs.keycodes.map[code]
    if not directions[key] and key ~= "return" then return false end
    local flags = e:getFlags()
    local raw = e:rawFlags()
    if not flags.alt or flags.ctrl or flags.cmd or flags.fn
        or not hasFlag(raw, masks.deviceLeftAlternate)
        or hasFlag(raw, masks.deviceRightAlternate) then
        return false
    end
    if key == "return" and flags.shift then return false end
    if captured[code] then return true end
    captured[code] = true
    if key == "return" then
        hs.timer.doAfter(0, function() rectangle("maximize") end)
    elseif flags.shift then
        hs.timer.doAfter(0, function() rectangle(placements[key]) end)
    else
        hs.timer.doAfter(0, function() focus(directions[key]) end)
    end
    return true
end):start()
