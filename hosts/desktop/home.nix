{ config, pkgs, streambar, ... }:
{
    imports = [ ../../homeManagerModules ];

    home.username = "exalone";
    home.homeDirectory = "/home/exalone";
    home.stateVersion = "25.11";
	home.pointerCursor = {
		package = pkgs.bibata-cursors;
		name = "Bibata-Modern-Classic";
		size = 24;
		gtk.enable = true;
		x11.enable = true;
	};
    catppuccin.enable = true;
    catppuccin.flavor = "mocha";
    programs.git = {
	enable = true;
	settings.user.name = "exalone-dev";
	settings.user.email = "362835983+exalone-dev@users.noreply.github.com";
    };
    programs.zsh = {
        enable = true;
        profileExtra = ''
            if [ -z "$WAYLAND_DISPLAY" ] && [ "$XDG_VTNR" = 1 ]; then
                exec mango
            fi
        '';
    };
    programs.yazi.enable = true;

    modules.foot.enable = true;
    modules.mango.enable = true;
    modules.tmux.enable = true;
    modules.tmux-sessionizer.enable = true;
	modules.rofi.enable = true;
    catppuccin.foot.enable = false;
    catppuccin.tmux.enable = false;

    home.file.".config/nvim".source = ../../config/nvim;

    programs.firefox = {
	enable = true;
        profiles.default = {
            name = "default";
	    extensions.force = true;
        };
    };

    programs.fzf = {
		enable = true;
    };

    home.packages = with pkgs; [
		(writeShellApplication {
			name = "ns";
			runtimeInputs = with pkgs; [
			fzf
				nix-search-tv
			];
			text = builtins.readFile "${pkgs.nix-search-tv.src}/nixpkgs.sh";
		})
		neovim
		tree-sitter
		clang
		clang-tools
		waybar
		fastfetch
		btop
		spotify
		ripgrep
		swaybg
		wl-clipboard
		grim
		slurp
		wget
		tree
		streambar
    ];
}

