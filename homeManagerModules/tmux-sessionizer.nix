{ config, lib, pkgs, ... }:

let
    tmux-sessionizer = pkgs.writeShellApplication {
	name = "tmux-sessionizer";
	runtimeInputs = with pkgs; [ config.programs.tmux.package fzf ];
	bashOptions = [ ];
	checkPhase = "";
	text = builtins.readFile "${pkgs.fetchFromGitHub {
	    owner = "ThePrimeagen";
	    repo = "tmux-sessionizer";
	    rev = "7edf8211e36368c29ffc0d2c6d5d2d350b4d729b";
	    hash = "sha256-4QGlq/cLbed7AZhQ3R1yH+44gmgp9gSzbiQft8X5NwU=";
	}}/tmux-sessionizer";
    };
in
{
    options.modules.tmux-sessionizer.enable = lib.mkEnableOption "tmux-sessionizer";

    config = lib.mkIf config.modules.tmux-sessionizer.enable {
	
	home.packages = [ tmux-sessionizer ];

	programs.tmux.extraConfig = ''
	    bind-key f new-window tmux-sessionizer
	'';

	xdg.configFile."tmux-sessionizer/tmux-sessionizer.conf".text = ''
	    TS_SEARCH_PATHS=(~ ~/Projects)
	'';

	home.file.".tmux-sessionizer".text = ''
	    tmux new-window -dn scratch
	    nvim .
	    clear
	'';

	programs.zsh.initContent = ''
	    bindkey -s '^f' "tmux-sessionizer\n"
	'';
    };
}

