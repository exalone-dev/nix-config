{ pkgs, ... }:
{
    imports = [ ../../homeManagerModules/tmux.nix ];

    home.username = "exalone";
    home.homeDirectory = "/Users/exalone";
    home.stateVersion = "26.11";

    modules.tmux.enable = true;

    home.file.".config/nvim".source = ../../config/nvim;
    home.packages = with pkgs; [
	tree-sitter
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
	    background-opacity = 0.9;
	    macos-titlebar-style = "hidden";
	};
    };

    programs.git = {
	enable = true;
	settings.user.name = "exalone-dev";
	settings.user.email = "362835983+exalone-dev@users.noreply.github.com";
    };
}
