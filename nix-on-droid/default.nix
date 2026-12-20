{pkgs, ...}: {
  environment.packages = with pkgs; [
    vim
    git
  ];

  environment.etcBackupExtension = ".bak";

  user.shell = "${pkgs.zsh}/bin/zsh";

  services.runit.enable = true;

  system.stateVersion = "24.05";

  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  imports = [
    ./modules/sshd.nix
    ./modules/runit.nix
  ];
}
