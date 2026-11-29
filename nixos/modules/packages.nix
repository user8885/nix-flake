{ pkgs, config, lib, ... }:
{
  nixpkgs.config.allowUnfree = true;

  programs.hyprland.enable = true;

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true; # Open ports in the firewall for Steam Remote Play
    dedicatedServer.openFirewall = true; # Open ports in the firewall for Source Dedicated Server
    localNetworkGameTransfers.openFirewall = true; # Open ports in the firewall for Steam Local Network Game Transfers
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    neovim 
    home-manager
    lutris
    gamescope
    nh
    mullvad
    mullvad-vpn
    cryptsetup
  ];
}
