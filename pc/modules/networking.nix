{ config, lib, pkgs, ... }:
{
    networking = {
        firewall = {
            # Open ports in the firewall.
            # ports 1714 to 1764 (UDP/TCP) are for kdeconnect
            allowedTCPPortRanges = [ 
            #{ from = 1714; to = 1764; } 
            ];
            allowedUDPPortRanges = [ 
            #{ from = 1714; to = 1764; } 
            ];

            # 8091 for searx im not sure how necessary this is tho :|
            allowedUDPPorts = [ 
            #8091
            ];
            allowedTCPPorts = [ 
            #8091
            ];

            # Or disable the firewall altogether.
            enable = true;
        };

        # wireless.enable = true;  # Enables wireless support via wpa_supplicant.

        # Configure network proxy if necessary
        # proxy.default = "http://user:password@proxy:port/";
        # proxy.noProxy = "127.0.0.1,localhost,internal.domain";

        hostName = "pc"; # Define your hostname.

        # Enable networking
        networkmanager.enable = true;
    };
}
