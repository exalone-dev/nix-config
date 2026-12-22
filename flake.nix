{
    description = "Hyprland on Nixos";

    inputs = {
	nixpkgs.url = "nixpkgs/nixos-unstable";
	home-manager = {
	    url = "github:nix-community/home-manager";
	    inputs.nixpkgs.follows = "nixpkgs";
	};
	nix-darwin = {
	    url = "github:nix-darwin/nix-darwin/master";
	    inputs.nixpkgs.follows = "nixpkgs";
	};
	streambar = {
	    url = "git+file:///home/exalone/Projects/streambar?rev=ad8c10f1ee6ef6864a8fc18fe8bf4e5710fdda11";
	    inputs.nixpkgs.follows = "nixpkgs";
	};
	catppuccin.url = "github:catppuccin/nix";
	mangowc.url = "github:DreamMaoMao/mangowc";
    };

    outputs = { self, nixpkgs, home-manager, nix-darwin, catppuccin, mangowc, streambar, ... }: {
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
			    extraSpecialArgs = { streambar = streambar.packages.x86_64-linux.default; };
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

	darwinConfigurations.macbook = nix-darwin.lib.darwinSystem {
	    modules = [
		./hosts/macbook/configuration.nix
		home-manager.darwinModules.home-manager
		{
		    home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			users.exalone = import ./hosts/macbook/home.nix;
			backupFileExtension = "backup";
		    };
		}
	    ];
	};
    };
}

