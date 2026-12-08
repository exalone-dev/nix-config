{ pkgs, ... }:
{
    imports = [ ../../homeManagerModules/tmux.nix ];

    home.username = "exalone";
    home.homeDirectory = "/Users/exalone";
    home.stateVersion = "26.11";

    modules.tmux.enable = true;

    home.file.".config/nvim".source = ../../config/nvim;
    home.packages = with pkgs; [
	neovim
	ripgrep
	clang
    ];

    programs.ghostty = {
	enable = true;
	package = pkgs.ghostty-bin;
	settings = {
	    font-family = "JetBrainsMono Nerd Font";
	    font-size = 13;
	    theme = "TokyoNight Moon";
	};
    };
}
