{
  config,
  pkgs,
  ...
}: {
  home.username = "makhang";
  home.homeDirectory = "/home/makhang";
  home.stateVersion = "22.05";
  news.display = "silent";
  programs.home-manager.enable = true;

  imports = [
    ./session.nix
    ./packages.nix
    ./gaming.nix
    ./services.nix
    ../common/android.nix
    ../common/wayland
    ../common/alacritty.nix
    ../common/zsh.nix
    ../common/fzf.nix
    ../common/git.nix
    ../common/neovim
    ../common/helix.nix
    ../common/packages.nix
    ../common/tmux.nix
    ../common/feh.nix
    ../common/gpg-agent.nix
    ../common/android.nix
    ../common/starship.nix
    ../common/zellij.nix
    ../common/playwright.nix
    ../common/desktop.nix
    ../common/bun.nix
    ../common/mise.nix
    ../common/cargo.nix
  ];
}
