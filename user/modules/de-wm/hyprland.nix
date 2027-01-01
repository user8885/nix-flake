{ pkgs, ... }: 

{
    imports = [
        ./misc-wc-mods/pkgs.nix
        ./themes/catppuccin.nix
    ];

    disabledModules = [
        ./themes/dracula.nix
        ./misc-wc-mods/swayidle.nix
    ];

    home = {
        packages = with pkgs; [
            hyprpolkitagent
            hyprpaper
        ];

        sessionVariables = {
            QT_QPA_PLATFORMTHEME = "qt6ct";
        };

    };

    xdg.portal.enable = true;
    xdg.portal.extraPortals = [ 
        pkgs.xdg-desktop-portal-hyprland
        pkgs.xdg-desktop-portal-gtk 
    ];

    xdg.portal.config.common.default = "xdg-desktop-portal-hyprland";
}
