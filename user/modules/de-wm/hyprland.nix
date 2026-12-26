{ config, pkgs, ... }: 

{
    imports = [
    ./themes/init.nix
    ./misc-wc-mods/pkgs.nix
    ];
    
    disabledModules = [
    ./misc-wc-mods/swayidle.nix
    ];

    home.packages = with pkgs; [
        xdg-desktop-portal-hyprland
        hyprpolkitagent
        hyprpaper
    ];
}
