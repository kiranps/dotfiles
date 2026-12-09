{
  lib,
  pkgs,
  ...
}:
with lib;
with pkgs; let
  mod4 = "Mod4";
in {
  wayland.windowManager.sway = {
    enable = true;
    wrapperFeatures.gtk = true; # Fixes common issues with GTK 3 apps
    config = rec {
      modifier = "${mod4}";
      terminal = "alacritty";
      # Finish initializing the daemon unlocked by PAM before it times out.
      startup = [
        {command = "${gnome-keyring}/bin/gnome-keyring-daemon --start --components=secrets";}
      ];
      keybindings = mkOptionDefault {
        "${mod4}+space" = "exec ${wofi}/bin/wofi --show drun";
        "${mod4}+f" = "exec firefox";
        "${mod4}+c" = "exec ${cliphist}/bin/cliphist list | ${wofi}/bin/wofi -dmenu | ${cliphist}/bin/cliphist decode | ${wl-clipboard}/bin/wl-copy";
        "${mod4}+Shift+f" = "fullscreen toggle";
        "F8" = "output HDMI-A-1 power toggle";
        "Print" = "exec ${grim}/bin/grim ~/Pictures/full-$(date +'%Y-%m-%d_%H-%M-%S').png";
        "Shift+Print" = "exec ${grim}/bin/grim -g \"$(${slurp}/bin/slurp)\" ~/Pictures/region-$(date +'%Y-%m-%d_%H-%M-%S').png";
        "k+l" = "exec ${grim}/bin/grim ~/Pictures/full-$(date +'%Y-%m-%d_%H-%M-%S').png";
      };
      bars = [];
      window = {
        hideEdgeBorders = "smart";
      };
      workspaceOutputAssign =
        (map (n: {
          output = "HDMI-A-1";
          workspace = toString n;
        }) (lib.range 1 5))
        ++ (map (n: {
          output = "eDP-1";
          workspace = toString n;
        }) (lib.range 6 9));
    };
    extraConfig = ''
      bindcode 127 Escape
    '';
  };
}
