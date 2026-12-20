{pkgs, ...}: {
  environment.packages = with pkgs; [
    vim
    git
  ];

  environment.etcBackupExtension = ".bak";

  services.runit.enable = true;

  system.stateVersion = "24.05";

  nix.extraOptions = ''
    experimental-features = nix-command flakes
  '';

  home-manager.config = ./home-manager.nix;

  imports = [
    ./modules/zsh.nix
    ./modules/sshd.nix
    ./modules/runit.nix
  ];
}
