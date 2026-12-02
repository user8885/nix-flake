{ pkgs, ...}:
{
    home.packages = with pkgs; [
        firefox
        mpv
        spotify
        keepassxc
        qbittorrent
        thunar

        protonplus
        bottles
        gamescope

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
