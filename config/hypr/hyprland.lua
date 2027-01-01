hl.monitor({
    output = "HDMI-A-1",
    mode = "1920x1080@240",
    position = "0x0",
    scale = "1",
    vrr = 2,
    bitdepth = 10,
    cm = "hdr",
    sdrbrightness = 2.5,
})

hl.monitor({
    output = "HDMI-A-2",
    mode = "1920x1080@100",
    position = "auto",
    scale = "1",
    vrr = 2,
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
        workspace = 4,
    },
    immediate = true,
})

hl.window_rule({
    match = {
        class = "steam",
    },
    workspace = "3 silent",
})

hl.window_rule({
    match = {
        class = "steam_app_default",
    },
    float = true,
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

require("keys")

hl.config({
    general = {
        col = {
            active_border = "rgb(f2cdcd)",
            inactive_border = "rgb(45475a)",
            nogroup_border = "rgb(45475a)",
            nogroup_border_active = "rgb(b4befe)",
        },
        gaps_in = 5,
        gaps_out = 10,
        layout = "dwindle",
        allow_tearing = true,
        border_size = 2,
    },
    decoration = {
        rounding = 0,
        blur = {
            enabled = true,
            size = 8,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
        },
        shadow = {
            enabled = false,
            color = "rgba(0,0,0,0.45)",
            offset = "-3, -3",
            range = 3,
        },
    },
    animations = {
        enabled = true,
    },
    dwindle = {
        preserve_split = true, 
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
    input = {
        kb_layout = "us",
        kb_options = "caps:swapescape",
        natural_scroll = false,
        force_no_accel = 1,
        follow_mouse = 1,
    },
})

hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/autostart")
end)
