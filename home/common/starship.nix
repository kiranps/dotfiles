{ pkgs, ... }:
{
  programs.starship = {
    enable = true;
    # Configuration written to ~/.config/starship.toml
    settings = {
      add_newline = true;
      command_timeout = 1000;
      scan_timeout = 10;

      # Boxed two-line prompt (ANSI colors, follows terminal theme)
      format = ''
        [╭─ ](bold fg:bright-black)$os$username$hostname$directory$git_branch$git_status$git_state$nix_shell$docker_context$fill$cmd_duration$status$battery$time
        [╰─ ](bold fg:bright-black)$character '';

      # =======================
      # Context
      # =======================
      os = {
        disabled = false;
        format = "[ $symbol ]($style)";
        style = "bold yellow";
      };

      username = {
        show_always = true;
        format = "[$user]($style)";
        style_user = "bold cyan";
        style_root = "bold red";
      };

      hostname = {
        ssh_only = true;
        format = "[@$hostname]($style)";
        style = "bold cyan";
      };

      directory = {
        truncation_length = 3;
        truncation_symbol = "…/";
        truncate_to_repo = true;
        read_only = " 󰌾";
        format = "[ $path ]($style)[$read_only]($read_only_style)";
        style = "bold blue";
        read_only_style = "bold red";
        substitutions = {
          Documents = "󰈙";
          Downloads = "󰉍";
          Music = "󰝚";
          Pictures = "󰋩";
          Videos = "󰕧";
          ".config" = "󱁿";
          ".dotfiles" = "";
        };
      };

      # =======================
      # Git
      # =======================
      git_branch = {
        format = "[ $symbol$branch ]($style)";
        symbol = " ";
        style = "bold purple";
      };

      git_status = {
        format = "[$all_status$ahead_behind ]($style)";
        style = "bold red";
        conflicted = "=";
        ahead = "⇡";
        behind = "⇣";
        diverged = "⇕";
        up_to_date = "";
        untracked = "?";
        stashed = "≡";
        modified = "!";
        staged = "+";
        renamed = "»";
        deleted = "✘";
      };

      git_state = {
        format = "[ $state ]($style)";
        style = "bold yellow";
      };

      # =======================
      # Environments
      # =======================
      nix_shell = {
        format = "[ $symbol$name ]($style)";
        style = "bold cyan";
      };

      docker_context = {
        format = "[ $symbol$context ]($style)";
        style = "bold blue";
      };

      # =======================
      # Timing & Status
      # =======================
      cmd_duration = {
        min_time = 2000;
        show_milliseconds = false;
        format = "[ $duration ]($style)";
        style = "bold yellow";
      };

      status = {
        disabled = false;
        format = "[ $status ]($style)";
        style = "bold red";
      };

      battery = {
        disabled = false;
        full_symbol = "󰂅";
        charging_symbol = "󰂄";
        discharging_symbol = "󰁾";
        unknown_symbol = "󰂑";
        empty_symbol = "󰂎";
        format = "[ $percentage$symbol ]($style)";
        display = [
          {
            threshold = 10;
            style = "bold red";
          }
          {
            threshold = 30;
            style = "bold yellow";
          }
          {
            threshold = 100;
            style = "bold green";
          }
        ];
      };

      time = {
        disabled = false;
        time_format = "%R";
        format = "[ $time ]($style)";
        style = "bold bright-black";
      };

      # =======================
      # Prompt
      # =======================
      fill.symbol = " ";

      character = {
        success_symbol = "[❯](bold green)";
        error_symbol = "[❯](bold red)";
        vimcmd_symbol = "[❮](bold purple)";
      };

      # =======================
      # Languages
      # =======================
      python = {
        format = "[ $symbol$pyenv_prefix($version)($virtualenv) ]($style)";
        style = "bold yellow";
      };
      nodejs.style = "bold green";
      rust.style = "bold yellow";
      golang.style = "bold cyan";
      lua.style = "bold blue";
    };
  };
}
