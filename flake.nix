{
    description = "Hyprland on Nixos";

    inputs = {
	nixpkgs.url = "nixpkgs/nixos-unstable";
	home-manager = {
	    url = "github:nix-community/home-manager";
	    inputs.nixpkgs.follows = "nixpkgs";
	};
	catppuccin.url = "github:catppuccin/nix";
	mangowc.url = "github:DreamMaoMao/mangowc";
    };

    outputs = { self, nixpkgs, home-manager, catppuccin, mangowc, ... }: {
	nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
	    system = "x86_64-linux";
	    modules = [
		./hosts/desktop/configuration.nix
		    catppuccin.nixosModules.catppuccin
		    home-manager.nixosModules.home-manager
		    mangowc.nixosModules.mango
		    {
			home-manager = {
			    useGlobalPkgs = true;
			    useUserPackages = true;
			    users.exalone = import ./hosts/desktop/home.nix;
			    backupFileExtension = "backup";
			    sharedModules = [ 
				catppuccin.homeModules.catppuccin 
				mangowc.hmModules.mango
			    ];

			};
		    }
	    ];    
	};
    };
}

