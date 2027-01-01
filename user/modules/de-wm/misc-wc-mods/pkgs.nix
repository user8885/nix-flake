{ config, pkgs, ... }:
{
    home.packages = with pkgs; [
        rofi
        waybar
        networkmanagerapplet
        swaynotificationcenter
        swayosd
        swaylock
        swaybg
        wlsunset
        grim
        slurp
        imv
    ];
}
