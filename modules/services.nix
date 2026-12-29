{ pkgs, ... }:
{
  services.lact.enable = true;
  services.ratbagd.enable = true;
  services.irqbalance.enable = true;
  services.flatpak.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  services.blueman.enable = true;
  services.udev = {
    packages = with pkgs; [
      qmk
      qmk-udev-rules
      via
      vial
    ];
    # KERNEL=="ntsync", MODE="0660", TAG+="uaccess"
    extraRules = ''
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="6964", ATTRS{idProduct}=="0075", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl" 
      SUBSYSTEM=="usb", ATTR{idVendor}=="096e", TAG+="uaccess"
      SUBSYSTEM=="usb", ATTR{idVendor}=="096e", MODE="0664", GROUP="users"
    '';
  };
  services.mpd.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
    wireplumber.enable = true;

    # Global low-latency defaults
    extraConfig.pipewire."92-low-latency" = {
      "context.properties" = {
        "default.clock.rate" = 48000; # Fixed rate avoids resampling latency
        "default.clock.quantum" = 128; # ~5 ms latency at 48 kHz
        "default.clock.min-quantum" = 32; # Allows top-tier interfaces to achieve ~1.5 ms
        "default.clock.max-quantum" = 512;
      };
    };
  };

  services.tailscale.enable = true;
  networking.firewall.checkReversePath = "loose";

  services.udisks2.enable = true;

  services.gvfs.enable = true;

  services.xserver.enable = true;
  services.xserver.desktopManager.runXdgAutostartIfNone = true;

  services.libinput = {
    enable = true;
    mouse = {
      accelProfile = "flat";
    };
  };

  # services.displayManager.lemurs.enable = true;

  services.system-config-printer.enable = true;
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.epson-escpr2 ];
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  services.gnome.gnome-keyring.enable = true;

  services.usbmuxd = {
    enable = true;
    package = pkgs.usbmuxd2;
  };
}
