local mods = { "ctrl", "alt", "cmd" }
local directions = { h = "focusWindowWest", j = "focusWindowSouth", k = "focusWindowNorth", l = "focusWindowEast" }

local function focus(direction)
    local current = hs.window.focusedWindow()
    if not current then return end
    -- Consulte a ordem visível no momento da tecla, inclusive após mover uma janela de Space.
    local visible = hs.fnutils.filter(hs.window.orderedWindows(), function(w) return w:isStandard() end)
    current[direction](current, visible, false, true)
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
local cycleWindows, cycleIndex
local optionDown = false

local function hasFlag(raw, mask)
    return mask and math.floor(raw / mask) % 2 == 1
end

-- A ordem precisa permanecer estável enquanto Option estiver pressionado,
-- mesmo quando o foco muda. Considere o Space visível da tela atual.
local function cycle(backward)
    if not cycleWindows then
        local current = hs.window.focusedWindow()
        local screen = current and current:screen()
        if not screen then return end
        local screenId = screen:id()
        cycleWindows = hs.fnutils.filter(hs.window.orderedWindows(), function(w)
            local candidateScreen = w:isStandard() and w:screen()
            return candidateScreen and candidateScreen:id() == screenId
        end)
        for i, w in ipairs(cycleWindows) do
            if w:id() == current:id() then cycleIndex = i; break end
        end
        if not cycleIndex then cycleWindows = nil; return end
    end
    if #cycleWindows < 2 then return end
    cycleIndex = (cycleIndex - 1 + (backward and -1 or 1)) % #cycleWindows + 1
    cycleWindows[cycleIndex]:focus()
end

local function resetCycle()
    cycleWindows, cycleIndex = nil, nil
end

local function rectangle(action)
    hs.task.new("/usr/bin/open", nil, {"-g", "rectangle://execute-action?name=" .. action}):start()
end

-- Apenas Option esquerdo + HJKL/Enter/Tab; nenhuma tecla é registrada.
-- O Option direito e combinações com Ctrl/Cmd passam intactos.
windowShortcutTap = hs.eventtap.new({event.types.keyDown, event.types.keyUp, event.types.flagsChanged}, function(e)
    if e:getType() == event.types.flagsChanged then
        local down = not not hasFlag(e:rawFlags(), masks.deviceLeftAlternate)
        if down ~= optionDown then resetCycle() end
        optionDown = down
        return false
    end
    local code = e:getKeyCode()
    if e:getType() == event.types.keyUp then
        if captured[code] then captured[code] = nil; return true end
        return false
    end
    local key = hs.keycodes.map[code]
    if not directions[key] and key ~= "return" and key ~= "tab" then return false end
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
    if key == "tab" then
        hs.timer.doAfter(0, function() cycle(flags.shift) end)
        return true
    end
    resetCycle()
    if key == "return" then
        hs.timer.doAfter(0, function() rectangle("maximize") end)
    elseif flags.shift then
        hs.timer.doAfter(0, function() rectangle(placements[key]) end)
    else
        hs.timer.doAfter(0, function() focus(directions[key]) end)
    end
    return true
end):start()
