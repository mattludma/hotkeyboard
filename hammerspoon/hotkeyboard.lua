-- FN shortcuts

local navKeys = {
    ["j"] = "left",
    ["k"] = "up",
    ["l"] = "down",
    [";"] = "right",
    ["u"] = "home",
    ["i"] = "delete",
    ["o"] = "forwarddelete",
    ["p"] = "end",
    ["g"] = "return",
    ["h"] = "escape",
    ["3"] = "forwarddelete",
    ["delete"] = "forwarddelete",
    ["forwarddelete"] = "forwarddelete"
}

local snapLeft = { x = 0, y = 0, w = 0.5, h = 1 }
local snapFull = { x = 0, y = 0, w = 1, h = 1 }
local snapRight = { x = 0.5, y = 0, w = 0.5, h = 1 }
local snapKeys = {
    [","] = snapLeft,
    ["m"] = snapFull,
    ["."] = snapRight
}
local lastSnaps = {}

local function sameFrame(a, b)
    return a.x == b.x and a.y == b.y and a.w == b.w and a.h == b.h
end

local dateFormats = {
    ["r"] = "%Y-%m-%d",
    ["t"] = "(%Y-%m-%d, %a)"
}

local cmdKeys = {
    ["a"] = true, ["s"] = true, ["z"] = true, ["x"] = true,
    ["c"] = true, ["v"] = true, ["b"] = true, ["y"] = true
}

local restartPromptOpen = false

_G.fnNavHandler = hs.eventtap.new({ hs.eventtap.event.types.keyDown, hs.eventtap.event.types.keyUp }, function(event)
    local flags = event:getFlags()

    -- Check if Fn (function) modifier key is pressed
    if flags.fn then
        local keyCode = event:getKeyCode()
        local keyString = hs.keycodes.map[keyCode]

        if keyString == "`" then
            return true
        end

        if keyString == "1" or keyString == "2" then
            if event:getType() == hs.eventtap.event.types.keyDown then
                _G.fnNavHandler:stop()
                if keyString == "1" then
                    hs.eventtap.keyStroke({}, "delete", 0)
                else
                    hs.eventtap.keyStroke({ "cmd" }, "delete", 0)
                end
                _G.fnNavHandler:start()
            end

            return true
        end

        if keyString and (navKeys[keyString] or dateFormats[keyString] or cmdKeys[keyString] or snapKeys[keyString] or keyString == "n" or keyString == "q" or keyString == "w" or keyString == "f" or keyString == "d" or keyString == "escape") then
            if event:getType() == hs.eventtap.event.types.keyDown then
                _G.fnNavHandler:stop()
                if keyString == "escape" then
                    if not restartPromptOpen and event:getProperty(hs.eventtap.event.properties.keyboardEventAutorepeat) == 0 then
                        restartPromptOpen = true
                        hs.dialog.alert(100, 100, function(button)
                            restartPromptOpen = false
                            if button == "Restart" then
                                hs.caffeinate.restartSystem()
                            end
                        end, "Restart your computer?", "Save your work before restarting.", "Cancel", "Restart", "warning")
                    end
                elseif keyString == "q" then
                    hs.eventtap.keyStroke({ "cmd" }, "q", 0)
                elseif keyString == "w" then
                    hs.caffeinate.lockScreen()
                elseif keyString == "f" then
                    hs.eventtap.keyStroke({ "cmd" }, "tab", 0)
                elseif keyString == "d" then
                    hs.eventtap.keyStroke({ "cmd", "shift" }, "tab", 0)
                elseif dateFormats[keyString] then
                    hs.eventtap.keyStrokes(os.date(dateFormats[keyString]))
                elseif snapKeys[keyString] or keyString == "n" then
                    if event:getProperty(hs.eventtap.event.properties.keyboardEventAutorepeat) == 0 then
                        local window = hs.window.focusedWindow()
                        local windowId = window and window:id()
                        if not windowId then
                            hs.alert.show("No focused window to resize")
                        elseif snapKeys[keyString] then
                            local frame = window:frame()
                            local screen = window:screen()
                            local lastSnap = lastSnaps[windowId]
                            local targetSnap = snapKeys[keyString]
                            if not screen then
                                hs.alert.show("No screen found for focused window")
                            else
                                if keyString ~= "m" and lastSnap and lastSnap.side == targetSnap
                                    and sameFrame(frame, lastSnap.frame) then
                                    if keyString == "," then
                                        screen = screen:toWest()
                                        targetSnap = snapRight
                                    else
                                        screen = screen:toEast()
                                        targetSnap = snapLeft
                                    end
                                end

                                if screen then
                                    window:setFrame(screen:fromUnitRect(targetSnap), 0)
                                    lastSnaps[windowId] = { side = targetSnap, frame = window:frame() }
                                else
                                    hs.alert.show("No screen in that direction")
                                end
                            end
                        else
                            local screen = window:screen()
                            if screen then
                                local frame = window:frame()
                                local screenFrame = screen:frame()
                                local width = frame.w * 0.75
                                local height = frame.h * 0.75
                                window:setFrame({
                                    x = screenFrame.x + (screenFrame.w - width) / 2,
                                    y = screenFrame.y + (screenFrame.h - height) / 2,
                                    w = width,
                                    h = height
                                }, 0)
                                lastSnaps[windowId] = nil
                            else
                                hs.alert.show("No screen found for focused window")
                            end
                        end
                    end
                else
                    local cleanFlags = {}
                    for _, modifier in ipairs({ "cmd", "ctrl", "alt", "shift" }) do
                        if flags[modifier] or (modifier == "cmd" and cmdKeys[keyString]) then
                            table.insert(cleanFlags, modifier)
                        end
                    end
                    hs.eventtap.keyStroke(cleanFlags, navKeys[keyString] or keyString, 0)
                end
                _G.fnNavHandler:start()
            end

            return true
        end
    end

    return false -- Let normal keypresses pass through
end)

_G.fnNavHandler:start()

-- Custom ascended characters
local shortcuts = {
    ["`"] = { lower = { "~" }, upper = { "°" } },
    ["tab"] = { lower = { "\t" }, upper = { "\t" } },
    ["e"] = {
        lower = { "é", "ě", "ę", "è", "ê", "ë" },
        upper = { "É", "Ě", "Ę", "È", "Ê", "Ë" }
    },
    ["r"] = {
        lower = { "ř", "ŕ" },
        upper = { "Ř", "Ŕ" }
    },
    ["t"] = {
        lower = { "ť", "þ" },
        upper = { "Ť", "Þ" }
    },
    ["y"] = {
        lower = { "ý" },
        upper = { "Ý" }
    },
    ["u"] = {
        lower = { "ú", "ů", "ù", "û", "ü", "ű" },
        upper = { "Ú", "Ů", "Ù", "Û", "Ü", "Ű" }
    },
    ["i"] = {
        lower = { "í", "ì", "î", "ï" },
        upper = { "Í", "Ì", "Î", "Ï" }
    },
    ["o"] = {
        lower = { "ó", "ô", "ò", "ö", "ő", "õ", "ø", "œ" },
        upper = { "Ó", "Ô", "Ò", "Ö", "Ő", "Õ", "Ø", "Œ" }
    },
    ["["] = {
        lower = { "«" },
        upper = { "‹" }
    },
    ["]"] = {
        lower = { "»" },
        upper = { "›" }
    },
    ["a"] = {
        lower = { "á", "ä", "ą", "à", "â", "ã", "å", "æ" },
        upper = { "Á", "Ä", "Ą", "À", "Â", "Ã", "Å", "Æ" }
    },
    ["s"] = {
        lower = { "š", "ś", "ß" },
        upper = { "Š", "Ś", "ẞ" }
    },
    ["d"] = {
        lower = { "ď", "đ", "ð" },
        upper = { "Ď", "Đ", "Ð" }
    },
    ["l"] = {
        lower = { "ľ", "ĺ", "ł" },
        upper = { "Ľ", "Ĺ", "Ł" }
    },
    [";"] = {
        lower = { "„" },
        upper = { "‚" }
    },
    ["'"] = {
        lower = { "“" },
        upper = { "‘" }
    },
    ["\\"] = {
        lower = { "”" },
        upper = { "’" }
    },
    ["z"] = {
        lower = { "ž", "ż", "ź" },
        upper = { "Ž", "Ż", "Ź" }
    },
    ["c"] = {
        lower = { "č", "ć", "ç" },
        upper = { "Č", "Ć", "Ç" }
    },
    ["n"] = {
        lower = { "ň", "ń", "ñ" },
        upper = { "Ň", "Ń", "Ñ" }
    },
    ["."] = {
        lower = { "…" },
        upper = { "…" }
    },
    ["space"] = {
        lower = { " " }, -- Non-breaking space (UTF-8)
        upper = { " " }
    },
}

local currentKey = nil
local currentMode = nil
local currentIndex = 0

_G.hotkeyboard_tap = hs.eventtap.new({ hs.eventtap.event.types.keyDown, hs.eventtap.event.types.flagsChanged }, function(event)
    local eventType = event:getType()
    local flags = event:getFlags()

    -- 1. Reset cycle state when Option (alt) key is released
    if eventType == hs.eventtap.event.types.flagsChanged then
        if not flags.alt then
            currentKey = nil
            currentMode = nil
            currentIndex = 0
        end
        return false
    end

    -- 2. Process shortcut when Option is held (and Cmd/Ctrl are not)
    if flags.alt and not (flags.cmd or flags.ctrl or flags.fn) then
        local keyCode = event:getKeyCode()
        local keyString = hs.keycodes.map[keyCode]

        if keyString and shortcuts[keyString] then
            local mode = flags.shift and "upper" or "lower"
            local charList = shortcuts[keyString][mode]

            local isCycling = (keyString == currentKey) and (mode == currentMode)

            if isCycling then
                currentIndex = (currentIndex % #charList) + 1
            else
                currentKey = keyString
                currentMode = mode
                currentIndex = 1
            end

            local outputChar = charList[currentIndex]

            -- Pause the eventtap while synthesizing keys to prevent event loops
            _G.hotkeyboard_tap:stop()

            if isCycling then
                hs.eventtap.keyStroke({}, "delete", 0)
                hs.timer.usleep(10000) -- 10ms microsecond delay for deletion to finish
            end

            hs.eventtap.keyStrokes(outputChar)

            _G.hotkeyboard_tap:start()

            return true -- Consume physical keypress
        end
    end

    -- Reset state if pressing an unmapped key while Option is held
    currentKey = nil
    currentMode = nil
    currentIndex = 0
    return false
end)

_G.hotkeyboard_tap:start()

print("Hotkeyboard: Full cycling version loaded!")