{pkgs, ...}: {
  home.stateVersion = "24.05";

  programs.zsh.enable = true;
  programs.gpg.enable = false;
  services.gpg-agent.enable = false;

  programs.starship.enable = true;
  programs.starship.settings = {
    palette = "catppuccin_mocha";
    palettes.catppuccin_mocha = {
      rosewater = "#f5e0dc";
      flamingo = "#f2cdcd";
      pink = "#f5c2e7";
      mauve = "#cba6f7";
      red = "#f38ba8";
      maroon = "#eba0ac";
      peach = "#fab387";
      yellow = "#f9e2af";
      green = "#a6e3a1";
      teal = "#94e2d5";
      sky = "#89dceb";
      sapphire = "#74c7ec";
      blue = "#89b4fa";
      lavender = "#b4befe";
      text = "#cdd6f4";
      subtext1 = "#bac2de";
      subtext0 = "#a6adc8";
      overlay0 = "#6c7086";
      surface0 = "#313244";
      surface1 = "#45475a";
      surface2 = "#585b70";
      base = "#1e1e2e";
      mantle = "#181825";
      crust = "#11111b";
    };
    directory.style = "bold blue";
    git_branch.style = "bold mauve";
    git_status.style = "bold red";
    nix_shell.style = "bold teal";
    cmd_duration.style = "bold yellow";
    character = {
      success_symbol = "[❯](bold green)";
      error_symbol = "[❯](bold red)";
    };
  };

  programs.zellij = {
    enable = true;
    settings = {
      theme = "catppuccin-mocha";
      default_shell = "${pkgs.zsh}/bin/zsh";
    };
  };

  programs.neovim = {
    enable = true;
    vimAlias = true;
    vimdiffAlias = true;
    plugins = with pkgs.vimPlugins; [
      {
        plugin = catppuccin-nvim;
        type = "lua";
        config = ''
          require("catppuccin").setup({ flavour = "mocha" })
          vim.cmd.colorscheme "catppuccin"
        '';
      }
    ];
  };

  programs.git = {
    enable = true;
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
    colors = {
      fg = "#cdd6f4";
      bg = "#1e1e2e";
      hl = "#f9e2af";
      "fg+" = "#cdd6f4";
      "bg+" = "#313244";
      "hl+" = "#f9e2af";
      info = "#89dceb";
      prompt = "#b4befe";
      spinner = "#f5c2e7";
      pointer = "#f5c2e7";
      marker = "#a6e3a1";
      header = "#89b4fa";
    };
  };
}
