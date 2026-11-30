hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@240",
    position = "0x0",
    scale = "1",
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "1920x1080@100",
    position = "1920x0",
    scale = "1",
})


hl.animation({
    leaf = "global",
    enabled = true,
    speed = 3,
    bezier = "default",
})
hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 2.5,
    bezier = "default",
    style = "popin",
})
hl.animation({
    leaf = "layers",
    enabled = true,
    speed = 1.5,
    bezier = "default",
    style = "popin",
})
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 3,
    bezier = "default",
    style = "slidevert",
})


hl.window_rule({
    match = {
        class = "xwaylandvideobridge",
    },
    workspace = "special:minimize silent",
})

hl.window_rule({
    match = {
        workspace = 3,
    },
    immediate = true,
})

hl.window_rule({
    match = {
        class = "gamescope",
    },
    immediate = true,
    workspace = "3 silent",
})

hl.window_rule({
    match = {
        class = "steam",
    },
    workspace = "3 silent",
})

hl.window_rule({
    match = {
        title = "^(dm-logout)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        title = "^(YAD)$",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "nwg-look",
    },
    float = true,
})

hl.window_rule({
    match = {
        class = "org.keepassxc.KeePassXC",
    },
    float = true,
})

hl.workspace_rule({ workspace = "1", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "2", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "3", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "4", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "5", monitor = "HDMI-A-1" })
hl.workspace_rule({ workspace = "6", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-2" })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-2" })


hl.env("XCURSOR_SIZE", "24")

-- Source: ~/.config/hypr/keys.conf — convert this file to Lua and ensure it is on Lua's package.path.
require("keys")

hl.config({
    general = {
        -- See https://wiki.hyprland.org/Configuring/Variables/ for more
        --col.active_border = rgb(BD93F9) rgb(FF79C6) 90deg
        --# col.active_border = rgb(BD93F9) 90deg
        --col.inactive_border = rgb(44475A)
        --col.nogroup_border = rgb(44475A)
        --col.nogroup_border_active = rgb(BD93F9) 90deg
        --
        col = {
            active_border = "rgb(f2cdcd)",
            inactive_border = "rgb(45475a)",
            nogroup_border = "rgb(45475a)",
            nogroup_border_active = "rgb(b4befe)",
        },
        gaps_in = 5,
        gaps_out = 10,
        layout = "dwindle",
        -- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
        allow_tearing = true,
        border_size = 3,
    },
    decoration = {
        -- See https://wiki.hyprland.org/Configuring/Variables/ for more
        rounding = 6,
        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
        },
        shadow = {
            enabled = true,
            color = "rgba(0,0,0,0.40)",
            offset = "-5, -5",
            range = 2,
        },
    },
    animations = {
        enabled = true,
    },
    dwindle = {
        -- See https://wiki.hyprland.org/Configuring/Dwindle-Layout/ for more
        --pseudotile = yes # master switch for pseudotiling. Enabling is bound to mainMod + P in the keybinds section below
        preserve_split = true, -- you probably want this
    },
    -- RULES
    -- allow tearing on certain workspaces
    misc = {
        -- See https://wiki.hyprland.org/Configuring/Variables/ for more
        force_default_wallpaper = 0, -- 0/1 = no wallpaper, -1 = anime wallpapers :)
        disable_hyprland_logo = true,
    },
    -- For all categories, see https://wiki.hyprland.org/Configuring/Variables/
    input = {
        kb_layout = "us",
        kb_options = "caps:swapescape",
        natural_scroll = false,
        force_no_accel = 1,
        follow_mouse = 1,
    },
    -- Example per-device config
    -- See https://wiki.hyprland.org/Configuring/Keywords/#per-device-input-configs for more
    --device {
    --    name = logitech-usb-receiver-mouse
    --}
    --env = QT_QPA_PLATFORMTHEME,qt6ct
})

hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/autostart")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)
