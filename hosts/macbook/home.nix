{ pkgs, ... }:
{
    imports = [ 
		../../homeManagerModules/tmux.nix
		../../homeManagerModules/tmux-sessionizer.nix 
	];

    home.username = "exalone";
    home.homeDirectory = "/Users/exalone";
    home.stateVersion = "26.11";

    modules.tmux.enable = true;
	modules.tmux-sessionizer.enable = true;

    home.file.".config/nvim".source = ../../config/nvim;
    home.packages = with pkgs; [
		(writeShellApplication {
			name = "ns";
			runtimeInputs = with pkgs; [
			fzf
				nix-search-tv
			];
			text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
		})
		tree-sitter
		neovim
		ripgrep
		clang
    ];

	programs.zsh.enable = true;

    programs.ghostty = {
	enable = true;
	package = pkgs.ghostty-bin;
	settings = {
	    font-family = "JetBrainsMono Nerd Font";
	    font-size = 13;
	    theme = "TokyoNight Moon";
	    background-opacity = 0.9;
	    macos-titlebar-style = "hidden";
		mouse-hide-while-typing = true;
	};
    };

    programs.git = {
	enable = true;
	settings.user.name = "exalone-dev";
	settings.user.email = "362835983+exalone-dev@users.noreply.github.com";
    };
}
