{ config, lib, ... }:
{
    options.modules.audio.enable = lib.mkEnableOption "audio";

    config = lib.mkIf config.modules.audio.enable {

	services.pipewire = {
	    enable = true;
	    alsa.enable = true;
	    alsa.support32Bit = true;
	    pulse.enable = true;
	};

	security.rtkit.enable = true;

	services.pipewire.wireplumber.extraConfig = {
	    "99-disable-mute" = {
		"monitor.alsa.rules" = [{
		    matches = [{ "node.name" = "alsa_output.usb-Kingston*"; }];
		    actions.update-props = {
			"node.pause-on-idle" = false;
			"audio.mute" = false;
		    };
		}];
	    };
	};
    };
}

