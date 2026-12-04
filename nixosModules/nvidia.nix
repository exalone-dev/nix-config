{ config, lib, ... }:
{

    options.modules.nvidia.enable = lib.mkEnableOption "nvidia";

    config = lib.mkIf config.modules.nvidia.enable {
	
	hardware.graphics.enable = true;
	hardware.nvidia = {
	    modesetting.enable = true;
	    open = true;
	    nvidiaSettings = true;
	    package = config.boot.kernelPackages.nvidiaPackages.latest;
	};

	boot.kernelParams = [ "nvidia_drm.fbdev=1" ];
	boot.initrd.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];

	services.xserver.videoDrivers =[ "nvidia" ];
    };
}
