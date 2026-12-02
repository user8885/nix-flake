{ config, lib, pkgs, ... }:
{
    home.packages = with pkgs; [
        zoxide
        starship
        fastfetch
        eza
        dwt1-shell-color-scripts
    ];
}
