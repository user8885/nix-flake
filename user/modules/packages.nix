{ pkgs, pkgs_unstable, ... }:
{
    home.packages = [
        pkgs.firefox
        pkgs.mpv
        pkgs.keepassxc
        pkgs.qbittorrent
        pkgs.thunar
        pkgs.protonplus

        pkgs.neovim
        pkgs.wl-clipboard
        pkgs.xclip
        pkgs.wget
        pkgs.pulsemixer
        pkgs.btop
        pkgs.unzip
        pkgs.playerctl
        pkgs.ripgrep
        pkgs.trash-cli   
        pkgs.nh

        pkgs.nerd-fonts.jetbrains-mono
        pkgs.nerd-fonts.iosevka
        pkgs.iosevka
    ];
}
