{ pkgs, ... }:

{
    nix.settings.experimental-features = ["nix-command" "flakes"];

    imports = [ 
        ./hardware-configuration.nix
        ./modules/networking.nix
        ./modules/time-locale.nix
        ./modules/virt-container.nix
        ./modules/services.nix

        ./modules/packages/packages.nix

        ./modules/de-wm/plasma.nix
    ];
    disabledModules = [
        ./modules/de-wm/hyprland.nix
        ./modules/de-wm/gnome.nix
        ./modules/de-wm/cosmic.nix
<<<<<<< HEAD
=======
        ./modules/packages/flatpak.nix
>>>>>>> f43bc35 (adding plasma configs)
    ];

    zramSwap = {
        enable = true;
        memoryPercent = 25;
    };

    boot = {
        #kernelPackages = pkgs.linuxPackages_cachyos-eac-bin;
        loader = {
            limine = {
                enable = true;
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
