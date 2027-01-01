{ lib, ... }: 

{
    imports = [
        ./modules/packages.nix
        ./modules/xdg-config.nix
        ./modules/term-shell/init.nix

        ./modules/de-wm/plasma.nix
    ];
    disabledModules = [
        ./modules/de-wm/hyprland.nix
        ./modules/de-wm/gnome.nix

        ./modules/flatpak.nix
        ./modules/fetch.nix
    ];

    nixpkgs.config.allowUnfree = true;

    programs.home-manager.enable = true;

    programs.git = {
        enable = true;
        settings.user.name = "User8885";
        settings.user.email = "takodajhorton@protonmail.com";
    };

# dconf.settings = {
#   "org/virt-manager/virt-manager/connections" = {
#     autoconnect = ["qemu:///system"];
#     uris = ["qemu:///system"];
#   };

# };  

    home = {
        username = "user";
        homeDirectory = "/home/user";
        stateVersion = "25.05";

        sessionVariables = {
            EDITOR = "nvim";
            MY_TERM = "kitty";
            PATH = "$HOME/.local/bin:$HOME/.local/scripts/dm-scripts:$PATH";

            XDG_DATA_DIRS = lib.mkForce "/var/lib/flatpak/exports/share:$HOME/.local/share/flatpak/exports/share:/run/current-system/sw/share:$HOME/.nix-profile/share";
            XDG_DATA_HOME = lib.mkForce "$HOME/.local/share/";
            XDG_STATE_HOME = lib.mkForce "$HOME/.local/state/";
            XDG_CONFIG_HOME = lib.mkForce "$HOME/.config/";
            XDG_CACHE_HOME = lib.mkForce "$HOME/.cache/";

            _JAVA_OPTIONS = "-Djava.util.prefs.userRoot='$XDG_CONFIG_HOME'/java/";
            GNUPGHOME = "$HOME/.local/share/gnupg/";
            GTK2_RC_FILES = "$XDG_CONFIG_HOME/gtk-2.0/gtkrc";
            HISTFILE = "$XDG_STATE_HOME/bash/history";

            NH_FLAKE = "$HOME/nix-flake/";
        };
    };

    services.home-manager.autoUpgrade = {
        enable = true;
        useFlake = true;
        flakeDir = "/home/user/nix-flake/";
        frequency = "weekly";
        preSwitchCommands = [ "nix flake update" ];
    };

    nix.gc = {
        automatic = true;
        dates = "weekly"; # Runs every week at 03:15 by default
            options = "-d"; # Keeps generations older than 30 days
            persistent = true; # Runs missed collections after system sleep/shutdown
    };

}
