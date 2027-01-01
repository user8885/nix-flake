{ pkgs, ... }:

{
    # Enable the COSMIC login manager
    services.displayManager.cosmic-greeter.enable = true;

    # Enable the COSMIC desktop environment
    services.desktopManager.cosmic.enable = true;

    environment.sessionVariables.COSMIC_DATA_CONTROL_ENABLED = 1;

    services.system76-scheduler.enable = true;

    programs.xwayland.enable = true;
    xdg.portal.enable = true;
    xdg.portal.extraPortals = [ 
        pkgs.xdg-desktop-portal-cosmic 
        pkgs.xdg-desktop-portal-gtk 
    ];

    xdg.portal.config.common.default = "xdg-desktop-portal-cosmic";
}
