--------------
---KEYBINDS---
--------------

--DONT FUCK WITH THIS UNLESS YOU WANT TO REMAP EVERYTHING
local mainMod = "SUPER" -- Sets "Windows" key as main modifier

--open terminal
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))

--close window
hl.bind(mainMod .. " + ALT + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))

--custom size screenshot
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("hyprshot -m region"))

--screenshot of a specific window
hl.bind(mainMod .. " + ALT + X", hl.dsp.exec_cmd("hyprshot -m window && hyprshot -m output"))

-- closeWindowBind:set_enabled(false)
hl.bind(mainMod .. " + M",
    hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

--open filemanager
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

--open textEditot
hl.bind(mainMod .. " + ALT + E", hl.dsp.exec_cmd(textEditor))

--open menu
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))

--open browser
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(browser))

--change orientation
hl.bind(mainMod .. " + ALT + C", hl.dsp.layout("togglesplit"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + A", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + D", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + W", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + S", hl.dsp.focus({ direction = "down" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + ALT + A", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + ALT +D", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + ALT + W", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ direction = "down" }))


for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + Z", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + ALT + Z", hl.dsp.window.move({ workspace = "special:magic" }))

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

--open widgets
--hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("/home/personal/.config/eww/widgetScripts/hotKeys.sh"))
--hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd("/home/personal/.config/eww/widgetScripts/keyCommands.sh"))

-- Enter resize mode
hl.bind(mainMod .. " + T", hl.dsp.submap("resize"))

-- Define the resize submap
hl.define_submap("resize", function()
    -- Arrow keys resize active window
    hl.bind("left", hl.dsp.window.resize({ x = -20, y = 0, relative = true }), { repeating = true })
    hl.bind("right", hl.dsp.window.resize({ x = 20, y = 0, relative = true }), { repeating = true })
    hl.bind("up", hl.dsp.window.resize({ x = 0, y = -20, relative = true }), { repeating = true })
    hl.bind("down", hl.dsp.window.resize({ x = 0, y = 20, relative = true }), { repeating = true })

    -- Exit resize mode
    hl.bind("escape", hl.dsp.submap("reset"))
    hl.bind("return", hl.dsp.submap("reset"))
    hl.bind(mainMod .. "+ T", hl.dsp.submap("reset"))
end)
