# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:


{
    nix.settings.experimental-features = ["nix-command" "flakes"];

    imports = [ 
        ./hardware-configuration.nix
        ./modules/services.nix
        ./modules/flatpak.nix
        ./modules/packages.nix
        ./modules/networking.nix
        ./modules/time-locale.nix
        ./modules/virt-container.nix
        ./modules/services.nix
        ./modules/hyprland.nix
    ];
    disabledModules = [
        ./modules/gnome.nix
    ];

    zramSwap = {
        enable = true;
        memoryPercent = 25;
    };

    chaotic.cachyos-eac.enable = true;

    boot = {
        #kernelPackages = pkgs.linuxPackages_cachyos-eac-bin;
        loader = {
            limine = {
                enable = false;
                secureBoot.enable = true;
            };
            efi.canTouchEfiVariables = true;
        };
    };


    environment = {
        variables = {
        };

        sessionVariables = {
            NIXOS_OZONE_WL = "1";
        };
    };

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.user = {
        isNormalUser = true;
        description = "user";
        extraGroups = [ "networkmanager" "wheel" ];
    };

    # security.pam.services.hyprlock = {};
    
    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };
    
    # This value determines the NixOS release from which the default
    # settings for stateful data, like file locations and database versions
    # on your system were taken. It‘s perfectly fine and recommended to leave
    # this value at the release version of the first install of this system.
    # Before changing this value read the documentation for this option
    # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
    system.stateVersion = "25.05"; # Did you read the comment? NO LOL.

    system.autoUpgrade = {
        enable = true;
        flake = "/home/user/nix-flake/"; # e.g., inputs.self.outPath
            flags = [
            "--commit-lock-file" # Automatically commits changes
            ];
        dates = "weekly"; # Schedule time
    };

}
