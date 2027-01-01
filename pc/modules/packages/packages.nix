{ pkgs, pkgs_unstable, ... }:

{
  hardware.i2c.enable = true;
  programs.dconf.enable = true; # fixes some error or something 
  programs.fish.enable = true;

  nixpkgs.config.allowUnfree = true;
  programs.steam = {
    enable = true;
    package = pkgs.steamWithMillennium;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  environment.systemPackages = with pkgs; [
      lutris
      gamescope
      gamemode

      distrobox

<<<<<<< HEAD
      sbctl
      neovim 
      home-manager
      mullvad
      mullvad-vpn
      cryptsetup
=======
      pkgs.sbctl
      pkgs.neovim 
      pkgs.home-manager
      pkgs.mullvad
      pkgs.mullvad-vpn
      pkgs.cryptsetup
>>>>>>> f43bc35 (adding plasma configs)

      adw-gtk3
      nerd-fonts.jetbrains-mono
      nerd-fonts.iosevka
      iosevka
  ];
}
