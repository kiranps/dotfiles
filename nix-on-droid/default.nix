{pkgs, ...}: {
  environment.packages = with pkgs; [
    git
  ];

  environment.etcBackupExtension = ".bak";

  terminal.font = "${pkgs.nerd-fonts.victor-mono}/share/fonts/truetype/NerdFonts/VictorMono/VictorMonoNerdFontMono-Regular.ttf";
  terminal.colors = {
    background = "#1e1e2e";
    foreground = "#cdd6f4";
    cursor = "#f5e0dc";
    color0 = "#45475a";
    color1 = "#f38ba8";
    color2 = "#a6e3a1";
    color3 = "#f9e2af";
    color4 = "#89b4fa";
    color5 = "#f5c2e7";
    color6 = "#94e2d5";
    color7 = "#bac2de";
    color8 = "#585b70";
    color9 = "#f38ba8";
    color10 = "#a6e3a1";
    color11 = "#f9e2af";
    color12 = "#89b4fa";
    color13 = "#f5c2e7";
    color14 = "#94e2d5";
    color15 = "#a6adc8";
  };

  services.runit.enable = true;

  system.stateVersion = "24.05";

  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  home-manager.config = ./home-manager.nix;

  user.shell = "${pkgs.zsh}/bin/zsh";

  imports = [
    ./modules/adb.nix
    ./modules/sshd.nix
    ./modules/runit.nix
  ];
}
