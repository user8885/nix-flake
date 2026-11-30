{ config, pkgs, pkgs_unstable, lib, ...}:
{
    home.packages = with pkgs; [
        firefox
        pkgs_unstable.mpv
        spotify
        keepassxc
        qbittorrent
        thunar

        neovim
        wl-clipboard
        xclip
        wget

        pulsemixer
        btop

        unzip
        playerctl
        ripgrep

        nerd-fonts.jetbrains-mono
        nerd-fonts.iosevka
        iosevka
    ];
}
