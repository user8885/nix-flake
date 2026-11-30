local myTerm = "kitty"

-- code:61 == '/' or '?'
hl.bind("SUPER + SHIFT + code:61", hl.dsp.exec_cmd("~/.config/hypr/showkeys"))

hl.bind("SUPER + CONTROL + Q", hl.dsp.exit())
hl.bind("SUPER + CONTROL + w", hl.dsp.exec_cmd("waybar-wrapper"))
hl.bind("SUPER + CONTROL + p", hl.dsp.exec_cmd("pkill hyprpaper; hyprpaper &"))
hl.bind("SUPER + q", hl.dsp.window.close())
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + space", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag())
hl.bind("SUPER + mouse:273", hl.dsp.window.resize())

hl.bind("SUPER + Return", hl.dsp.exec_cmd(myTerm))
hl.bind("ALT + Return", hl.dsp.exec_cmd("rofi-wrapper"))
hl.bind("ALT + e", hl.dsp.exec_cmd("thunar"))
hl.bind("ALT + b", hl.dsp.exec_cmd("firefox"))
hl.bind("ALT + s", hl.dsp.exec_cmd("steam"))
hl.bind("ALT + l", hl.dsp.exec_cmd("lutris"))
hl.bind("ALT + k", hl.dsp.exec_cmd("keepassxc"))
hl.bind("ALT + m", hl.dsp.exec_cmd("spotify"))
hl.bind("ALT + p", hl.dsp.exec_cmd(myTerm .. " -e pulsemixer"))
hl.bind("ALT + q", hl.dsp.exec_cmd("qbittorrent"))
--hl.bind("ALT + a", hl.dsp.exec_cmd("kate"))

hl.bind("SUPER + ALT + z", hl.dsp.exec_cmd("dm-hub"))
hl.bind("SUPER + ALT + l", hl.dsp.exec_cmd("dm-logout"))
hl.bind("SUPER + ALT + o", hl.dsp.exec_cmd("dm-url-open"))
hl.bind("SUPER + ALT + s", hl.dsp.exec_cmd("wlsunset-wrapper"))

hl.bind("code:107", hl.dsp.exec_cmd("grim ~/Pictures/Screenshots/$(date +'%s_grim.png')"))
hl.bind("SHIFT + code:107", hl.dsp.exec_cmd("grim -g \"$(slurp)\" ~/Pictures/Screenshots/$(date +'%s_grim.png')"))

hl.bind("SUPER + code:20", hl.dsp.workspace.toggle_special("scratch"))
hl.bind("SUPER + SHIFT + code:20", hl.dsp.window.move({ workspace = "special:scratch" }))

-- Switch workspaces with SUPER + [0-9]

hl.bind("SUPER + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = 5 }))

hl.bind("SUPER + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = 10 }))

-- Move active window to a workspace with SUPER + SHIFT + [0-9]
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))

hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Scroll through existing workspaces with SUPER + scroll
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e-1" }))

hl.bind("SUPER + SHIFT + mouse_up", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "e-1" }))

hl.bind("SUPER + u", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + i", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + SHIFT + u", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + i", hl.dsp.window.move({ workspace = "e-1" }))

-- Move focus with SUPER + (hjkl)
hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))

-- Move the windows around (hjkl)
hl.bind("SUPER + SHIFT + H", hl.dsp.window.move({ direction = "l" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.move({ direction = "r" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"))

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("swayosd-client --playerctl play-pause"))
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("swayosd-client --playerctl stop"))
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("swayosd-client --playerctl previous"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("swayosd-client --playerctl next"))

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("swayosd-client --brightness lower"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness raise"))
