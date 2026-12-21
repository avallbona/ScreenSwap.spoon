--- === ScreenSwap ===
---
--- Swap the visible windows between two screens with one hotkey.
---
--- Usage in ~/.hammerspoon/init.lua:
---   hs.loadSpoon("ScreenSwap")
---   spoon.ScreenSwap:bindHotkeys({ swap = {{"ctrl", "cmd"}, "a"} })

local obj = {}
obj.__index = obj

-- Metadata
obj.name = "ScreenSwap"
obj.version = "1.0"
obj.author = "Andreu Vallbona"
obj.homepage = "https://github.com/avallbona/ScreenSwap.spoon"
obj.license = "MIT - https://opensource.org/licenses/MIT"

--- ScreenSwap:swap()
--- Method
--- Move each visible standard window to the other screen.
--- Full-screen windows, minimized windows and windows in other Spaces stay where they are.
function obj:swap()
    local screens = hs.screen.allScreens()
    if #screens ~= 2 then
        hs.alert.show("ScreenSwap: two screens are necessary")
        return
    end
    local a, b = screens[1], screens[2]
    for _, win in ipairs(hs.window.visibleWindows()) do
        if win:isStandard() and not win:isFullScreen() and win:screen() then
            local target = (win:screen():id() == a:id()) and b or a
            win:moveToScreen(target, false, true, 0)
        end
    end
end

--- ScreenSwap:bindHotkeys(mapping)
--- Method
--- Bind the hotkey.
---
--- Parameters:
---  * mapping - A table with the key "swap", for example:
---    { swap = {{"ctrl", "cmd"}, "a"} }
function obj:bindHotkeys(mapping)
    hs.spoons.bindHotkeysToSpec({ swap = hs.fnutils.partial(self.swap, self) }, mapping)
    return self
end

return obj
