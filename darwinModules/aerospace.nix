{ config, lib, ... }:
{
    options.modules.aerospace.enable = lib.mkEnableOption "aerospace";

    config = lib.mkIf config.modules.aerospace.enable {
	services.aerospace = {
	    enable = true;
	    settings = {
		gaps = {
		    inner.horizontal = 8;
		    inner.vertical = 8;
		    outer.left = 8;
		    outer.right = 8;
		    outer.top = 8;
		    outer.bottom = 8;
		};

		mode.main.binding = {
		    alt-enter = "exec-and-forget open -na Ghostty";

		    alt-h = "focus left";
		    alt-j = "focus down";
		    alt-k = "focus up";
		    alt-l = "focus right";

		    alt-shift-h = "move left";
		    alt-shift-j = "move down";
		    alt-shift-k = "move up";
		    alt-shift-l = "move right";

		    alt-q = "close";
		    alt-f = "fullscreen";
		    alt-backslash = "layout floating tiling";
		    alt-shift-r = "reload-config";

		    alt-1 = "workspace 1";
		    alt-2 = "workspace 2";
		    alt-3 = "workspace 3";
		    alt-4 = "workspace 4";
		    alt-5 = "workspace 5";
		    alt-6 = "workspace 6";
		    alt-7 = "workspace 7";
		    alt-8 = "workspace 8";
		    alt-9 = "workspace 9";
		};
	    };
	};

	services.jankyborders = {
	    enable = true;
	    active_color = "0xff82aaff";
	    inactive_color = "0xff444a73";
	    width = 5.0;
	    hidpi = true;
	};
    };
}
