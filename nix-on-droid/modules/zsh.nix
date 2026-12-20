{pkgs, ...}: {
  environment.packages = [
    pkgs.zsh
    pkgs.starship
  ];

  user.shell = "${pkgs.zsh}/bin/zsh";

  environment.etc."zshrc".text = ''
    eval "$( ${pkgs.starship}/bin/starship init zsh)"
  '';
}
