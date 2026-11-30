{
    stdenv,
}:

stdenv.mkDerivation {
    pname = "catppuccin-mocha-flamingo-theme";
    version = "0.1";
    
    src = ./share;

    installPhase = ''
    mkdir -p $out/share/themes $out/share/Kvantum

    cp -r themes/* $out/share/themes
    cp -r Kvantum/* $out/share/Kvantum
    '';
}
