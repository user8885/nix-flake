{ config, pkgs, ... }:
{
    imports = [
        ./ly.nix
    ];

    programs.hyprland.enable = true;
}

