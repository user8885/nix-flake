{ config, pkgs, ... }:

{
    services = {
        openssh.enable = true;

        mullvad-vpn.enable = true;

        dbus.implementation = "broker";

        xserver = {
            enable = true;

            # Enable/Disable display manager DISABLE TO BOOT TO TTY MUST BE LIGHTDM WTH??
            displayManager.lightdm.enable = false;

            xkb = {
                layout = "us";
                options = "caps:swapescape";
                variant = "";
            };

            # Enable touchpad support (enabled default in most desktopManager).
            # libinput.enable = true;
        };

        # Enable automatic login for the user.
        #services.displayManager.autoLogin.enable = true;
        #services.displayManager.autoLogin.user = "user";

        gvfs.enable = true; # Mount, trash, and other functionalities
            tumbler.enable = true; # Thumbnail support for images

            printing.enable = true;

    };

    hardware.bluetooth.enable = true; # enables support for Bluetooth
    hardware.bluetooth.powerOnBoot = true; # powers up the default Bluetooth controller on boot
    services.blueman.enable = true;

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
    };

}
