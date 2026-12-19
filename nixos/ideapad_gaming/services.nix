{pkgs, ...}: {
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --remember --cmd sway";
        user = "greeter";
      };
    };
  };

  programs.atop = {
    enable = true;
  };

  environment.etc."default/atop".text = ''
    LOGINTERVAL=15
    LOGGENERATIONS=28
    LOGOPTS="-R"
  '';

  systemd.services.samba-nmbd.enable = false;
  systemd.services.sambawinbindd = {enable = false;};
  services.pulseaudio.enable = false;
  services.speechd.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    audio.enable = true;
    jack.enable = true;
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    publish = {
      enable = true;
      addresses = true;
      workstation = true;
    };
  };

  services.udev.extraRules = ''
    KERNEL=="i2c-[0-9]*", GROUP="i2c", MODE="0660"
  '';

  services.openssh.enable = true;
  services.gvfs.enable = true;
  #services.tailscale.enable = true;
  systemd.services.NetworkManager-wait-online.enable = false;
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5; # percent
    freeSwapThreshold = 5;
  };

  #services.jellyfin = {
  #enable = true;
  #openFirewall = true;
  #};

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;
  programs.dconf.enable = true;
  systemd.services.nixdeck.serviceConfig.SupplementaryGroups = ["i2c"];
  services.nixdeck = {
    enable = true;
    #package =
    #pkgs.runCommand "nixdeck-dev" {
    #src = builtins.path {
    #path = /home/makhang/code/projects/nixdeck/linux/target/release/nixdeck;
    #name = "nixdeck-dev-binary";
    #};
    #} ''
    #mkdir -p "$out/bin"
    #install -m755 "$src" "$out/bin/nixdeck"
    #'';
    desktopControls.user = "makhang";
    openFirewall = true;
    commands = {
      uptime = "uptime";
      suspend = "systemctl suspend";
      shutdown = "shutdown -h now";
      display_off_on = "${pkgs.wlopm}/bin/wlopm --toggle HDMI-A-1";
    };
  };
}
