{ config, ... }:

let
    flakeDir = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix-flake";
    configDir = "${flakeDir}/config/";
in 
{
    xdg.configFile = { 
        "Thunar".source = "${configDir}/Thunar";
        "hypr".source = "${configDir}/hypr";
        "fish".source = "${configDir}/fish";
        "kitty/Catppuccin-Mocha.conf".source = "${configDir}/kitty/Catppuccin-Mocha.conf";
        "cosmic".source = "${configDir}/cosmic";
        "niri".source = "${configDir}/niri";
        "waybar".source = "${configDir}/waybar";
        "swaync".source = "${configDir}/swaync";
        "yazi".source = "${configDir}/yazi";
        "rofi".source = "${configDir}/rofi";
        "fastfetch".source = "${configDir}/fastfetch";
        "nvim".source = "${configDir}/nvim";
        "btop".source = "${configDir}/btop";
        "bspwm".source = "${configDir}/bspwm";
        "awesome".source = "${configDir}/awesome";
        "dm-scripts".source = "${configDir}/dm-scripts";
        #picom".source = "${configDir}/picom";
        "polybar".source = "${configDir}/polybar";
        "qtile".source = "${configDir}/qtile";
        "sway".source = "${configDir}/sway";
        "sxhkd".source = "${configDir}/sxhkd";
        "pipewire".source = "${configDir}/pipewire";
        "wireplumber".source = "${configDir}/wireplumber";
        "keepassxc".source = "${configDir}/keepassxc";
        "gtk-3.0/bookmarks".source = "${configDir}/gtk-3.0/bookmarks";

    };

    home.file = {
        ".local/bin".source = "${flakeDir}/scripts/bin";
        ".Xresources".source = "${configDir}/mocha.Xresources";
    };
}
