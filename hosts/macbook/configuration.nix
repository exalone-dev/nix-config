{ pkgs, ... }:
{
    imports = [ ../../darwinModules ];
    
    nixpkgs.hostPlatform = "aarch64-darwin";
    nixpkgs.config.allowUnfree = true;

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    system.primaryUser = "exalone";
    users.users.exalone.home = "/Users/exalone";

    networking.hostName = "macbook";
    networking.localHostName = "macbook";
    networking.computerName = "macbook";

    fonts.packages = [ pkgs.nerd-fonts.jetbrains-mono ];

    system.stateVersion = 6;

    modules.aerospace.enable = true;

    system.defaults.dock = {
	autohide = true;
	show-recents = false;
	persistent-apps = [ ];
    };

    system.keyboard = {
	enableKeyMapping = true;
	remapCapsLockToEscape = true;
    };
}

    
