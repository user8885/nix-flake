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

        neovim
        wl-clipboard
        xclip
        wget

        pulsemixer
        btop

        unzip
        playerctl
        ripgrep
        trash-cli   

        nerd-fonts.jetbrains-mono
        nerd-fonts.iosevka
        iosevka
    ];
}
