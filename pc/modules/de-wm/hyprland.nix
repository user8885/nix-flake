{ pkgs, ... }:

{
    imports = [
        ./ly.nix
    ];

    programs.hyprland.enable = true;
    programs.xwayland.enable = true;
}

