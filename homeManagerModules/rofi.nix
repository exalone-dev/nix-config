{ config, lib, ... }:
{
	options.modules.rofi.enable = lib.mkEnableOption "rofi";

	config = lib.mkIf config.modules.rofi.enable {
		programs.rofi = {
			enable = true;

			settings = {
				modi = "drun,run,window";
				show-icons = true;
				terminal = "foot";
				font = "JetBrainsMono Nerd Font 12";

				display-drun = "  Apps";
				display-run = "  Run";
				display-window = " Windows";

				drun-display-format = "{name}";
			};
		};
	};
}
