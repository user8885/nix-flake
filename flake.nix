{
    inputs = {
        nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
        #nixpkgs_unstable.url = "github:nixos/nixpkgs/nixos-unstable";
        home-manager.url = "github:nix-community/home-manager/release-26.11";

        nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
        areofyl-fetch.url = "github:areofyl/fetch";
        chaotic.url = "github:chaotic-cx/nyx/nyxpkgs-unstable";
        catppuccin-mocha-flamingo-theme.url = "github:user8885/catppuccin-mocha-flamingo-theme";

    };

    outputs = { self, nixpkgs, chaotic, ... } @ inputs:
    let
        system = "x86_64-linux";
        pkgs = nixpkgs.legacyPackages.${system};
        #pkgs_unstable = inputs.nixpkgs_unstable.legacyPackages.${system};

        catp_pkg = inputs.catppuccin-mocha-flamingo-theme.packages.${system}.default;
        flatpak = inputs.nix-flatpak.homeManagerModules.nix-flatpak;
    in 
    {
        nixosConfigurations.pc = nixpkgs.lib.nixosSystem {
            inherit system;
            modules = [ 
                ./pc/configuration.nix 
                inputs.nix-flatpak.nixosModules.nix-flatpak
                chaotic.nixosModules.nyx-cache
                chaotic.nixosModules.nyx-overlay
                chaotic.nixosModules.nyx-registry
                chaotic.nixosModules.cachyos-eac
            ];
            specialArgs = {
                inherit inputs; #pkgs_unstable 
            };
        };

        homeConfigurations.user = inputs.home-manager.lib.homeManagerConfiguration {
            inherit pkgs;
            modules = [ ./user/home.nix ];
            extraSpecialArgs = {
                inherit inputs flatpak catp_pkg; #pkgs_unstable 
            };
        };

    };
}
