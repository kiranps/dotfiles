{pkgs, ...}: {
  environment.packages = [
    pkgs.zsh
  ];

  user.shell = "${pkgs.zsh}/bin/zsh";
}
