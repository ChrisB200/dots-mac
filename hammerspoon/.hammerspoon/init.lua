-- init.lua for Hammerspoon

-- Make sure Hammerspoon has Accessibility permissions enabled:
-- System Settings → Security & Privacy → Privacy & Accessibility → Add/enable Hammerspoon

-- Optional: reduce animation so focus changes feel snappier
hs.window.animationDuration = 0

-- Helper to get focused window safely
local function safeFocusedWindow()
  local win = hs.window.focusedWindow()
  if not win then
    hs.alert.show("No focused window!")
    return nil
  end
  return win
end

-- Bind Ctrl-H/J/K/L for directional focus
hs.hotkey.bind({ "ctrl", "shift" }, "h", function()
  local win = safeFocusedWindow()
  if win then
    -- focus window to the west (left)
    win:focusWindowWest(nil, true, false)
  end
end)

hs.hotkey.bind({ "ctrl", "shift" }, "l", function()
  local win = safeFocusedWindow()
  if win then
    -- focus window to the east (right)
    win:focusWindowEast(nil, true, false)
  end
end)

hs.hotkey.bind({ "ctrl", "shift" }, "k", function()
  local win = safeFocusedWindow()
  if win then
    -- focus window to the north (up)
    win:focusWindowNorth(nil, true, false)
  end
end)

hs.hotkey.bind({ "ctrl", "shift" }, "j", function()
  local win = safeFocusedWindow()
  if win then
    -- focus window to the south (down)
    win:focusWindowSouth(nil, true, false)
  end
end)

-- Keybind to minimize window
hs.hotkey.bind({ "shift", "ctrl" }, "W", function()
  local win = safeFocusedWindow()
  if win then
    win:minimize()
  end
end)

-- Keybind to close (fully) window
hs.hotkey.bind({ "shift", "ctrl" }, "Q", function()
  local win = safeFocusedWindow()
  if win then
    win:close()
  end
end)

-- Hotkey to open a new iTerm2 window
hs.hotkey.bind({ "ctrl", "shift" }, "return", function()
  -- Try to launch iTerm2 or bring it to front
  local app = hs.application.get("iTerm2")
  if not app then
    hs.application.launchOrFocus("iTerm2")
    -- Wait a bit and then ensure a window exists
    hs.timer.doAfter(0.5, function()
      hs.application.launchOrFocus("iTerm2")
    end)
  else
    -- If iTerm2 is running, tell it to create a new window via AppleScript
    hs.osascript.applescript([[
            tell application "iTerm2"
                create window with default profile
                activate
            end tell
        ]])
  end
end)

-- Hotkey to focus Zen Browser or open it if not running
hs.hotkey.bind({ "ctrl", "shift" }, "space", function()
  local appName = "Zen" -- adjust if needed
  local app = hs.application.get(appName)

  if app then
    -- If it's running, just focus it
    hs.application.launchOrFocus(appName)
  else
    -- Not running, launch it
    hs.application.launchOrFocus(appName)
  end
end)

-- Hotkey to open a *new instance* of Zen Browser even if already running
hs.hotkey.bind({ "ctrl", "shift", "alt" }, "space", function()
  -- shell command open -n opens new instance
  local appPath = "/Applications/Zen" -- adjust path
  hs.execute('open -n "' .. appPath .. '"')
end)
