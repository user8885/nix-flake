{ pkgs, lib, ... }:
{
    imports = [ 
        ./fish.nix
        ./kitty.nix
        ./shell-pkgs.nix
    ];
}
