# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:


{

    chaotic.cachyos-eac.enable = true;

    specialisation.eac.configuration = { pkgs, ... }: {
        nixpkgs.config.allowUnfreePackages = [ "epic-games-launcher" ];
        environment.systemPackages = [ pkgs.epic-games-launcher ];
    };

    virtualisation.podman = {
        enable = true;
        dockerCompat = true;
    };

    programs.appimage = {
        enable = true;
        binfmt = true;
    };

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

    nix.settings.experimental-features = ["nix-command" "flakes"];
    programs.dconf.enable = true; # fixes some error or something 

    imports = [ 
        ./hardware-configuration.nix
        ./modules/services.nix
        ./modules/flatpak.nix
        ./modules/packages.nix
        ./modules/networking.nix
        ./modules/time-locale.nix
        ./modules/services.nix
    ];
    disabledModules = [
        ./modules/greetd.nix
        ./modules/gnome.nix
    ];

    environment = {
        variables = {
        };

        sessionVariables = {
            NIXOS_OZONE_WL = "1";
        };
    };

    programs.fish.enable = true;

    programs.xwayland.enable = true;
    xdg.portal.enable = true;
    xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-hyprland ];
    xdg.portal.config.common.default = "xdg-desktop-portal-hyprland";

    programs.virt-manager.enable = true;
    users.groups.libvirtd.members = ["user"];
    virtualisation.libvirtd.enable = true;
    virtualisation.spiceUSBRedirection.enable = true;

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.user = {
        isNormalUser = true;
        description = "user";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [
        ];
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
