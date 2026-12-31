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
		    cmd-enter = "exec-and-forget open -na Ghostty";

		    cmd-h = "focus left";
		    cmd-j = "focus down";
		    cmd-k = "focus up";
		    cmd-l = "focus right";

		    cmd-shift-h = "move left";
		    cmd-shift-j = "move down";
		    cmd-shift-k = "move up";
		    cmd-shift-l = "move right";

		    cmd-q = "close";
		    cmd-shift-f = "fullscreen";
		    cmd-backslash = "layout floating tiling";
		    cmd-shift-r = "reload-config";

		    cmd-1 = "workspace 1";
		    cmd-2 = "workspace 2";
		    cmd-3 = "workspace 3";
		    cmd-4 = "workspace 4";
		    cmd-5 = "workspace 5";
		    cmd-6 = "workspace 6";
		    cmd-7 = "workspace 7";
		    cmd-8 = "workspace 8";
		    cmd-9 = "workspace 9";

			alt-1 = "move-node-to-workspace --focus-follows-window 1";
			alt-2 = "move-node-to-workspace --focus-follows-window 2";
			alt-3 = "move-node-to-workspace --focus-follows-window 3";
			alt-4 = "move-node-to-workspace --focus-follows-window 4";
			alt-5 = "move-node-to-workspace --focus-follows-window 5";
			alt-6 = "move-node-to-workspace --focus-follows-window 6";
			alt-7 = "move-node-to-workspace --focus-follows-window 7";
			alt-8 = "move-node-to-workspace --focus-follows-window 8";
			alt-9 = "move-node-to-workspace --focus-follows-window 9";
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
