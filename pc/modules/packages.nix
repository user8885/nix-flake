{ pkgs, config, lib, ... }:
{
  nixpkgs.config.allowUnfree = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  environment.systemPackages = with pkgs; [
   lutris
   gamescope
   gamemode

    distrobox

    sbctl
    neovim 
    home-manager
    nh
    mullvad
    mullvad-vpn
    cryptsetup
  ];
}
