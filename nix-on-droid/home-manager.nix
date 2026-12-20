{...}: {
  home.stateVersion = "24.05";

  imports = [
    ../home/common/zsh.nix
    ../home/common/starship.nix
  ];
}
