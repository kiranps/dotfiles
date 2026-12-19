{ pkgs, lib, ... }:
let
  zellij = lib.getExe pkgs.zellij;
  sessionNumber = pkgs.writeShellApplication {
    name = "zellij-session-number";
    runtimeInputs = [ pkgs.coreutils pkgs.util-linux ];
    text = ''
      state_dir="''${XDG_STATE_HOME:-$HOME/.local/state}/zellij"
      mkdir -p "$state_dir"
      exec 9>"$state_dir/session-counter.lock"
      flock -x 9

      last=0
      if [[ -f "$state_dir/session-counter" ]]; then
        read -r last < "$state_dir/session-counter"
      fi

      old_name="''${1:-}"
      found=false
      while IFS= read -r existing; do
        if [[ "$existing" =~ ^[1-9][0-9]*$ ]] && (( existing > last )); then
          last=$existing
        fi
        if [[ -n "$old_name" && "$existing" == "$old_name" ]]; then
          found=true
        fi
      done < <(${zellij} list-sessions --short 2>/dev/null || true)

      next=$((last + 1))
      if [[ -n "$old_name" ]]; then
        # The session may already have been renamed by another pane.
        "$found" || exit 1
        ${zellij} --session "$old_name" action rename-session "$next" >/dev/null
      fi
      printf '%s\n' "$next" > "$state_dir/session-counter.tmp"
      mv "$state_dir/session-counter.tmp" "$state_dir/session-counter"
      printf '%s\n' "$next"
    '';
  };
  launcher = pkgs.writeShellScriptBin "zellij" ''
    if [[ $# -eq 0 ]]; then
      session_number=$(${lib.getExe sessionNumber}) || exit 1
      exec ${zellij} --session "$session_number"
    fi
    exec ${zellij} "$@"
  '';
in
{
  # Sessions created by the built-in session manager bypass the launcher.
  programs.zsh.initContent = ''
    if [[ -n "$ZELLIJ_SESSION_NAME" && "$ZELLIJ_SESSION_NAME" != <-> ]]; then
      if session_number=$(${lib.getExe sessionNumber} "$ZELLIJ_SESSION_NAME" 2>/dev/null); then
        export ZELLIJ_SESSION_NAME="$session_number"
      fi
      unset session_number
    fi
  '';

  programs.zellij = {
    enable = true;
    package = lib.hiPrio (pkgs.symlinkJoin {
      pname = "zellij-numbered";
      inherit (pkgs.zellij) version;
      paths = [ pkgs.zellij ];
      postBuild = ''
        rm "$out/bin/zellij"
        ln -s ${launcher}/bin/zellij "$out/bin/zellij"
      '';
      meta = pkgs.zellij.meta;
    });

    # Keep the compact layout and use zjstatus to format numbered tabs.
    extraConfig = ''
      plugins {
        compact-bar location="file:${pkgs.zellijPlugins.zjstatus}" {
          format_left "#[fg=#282828,bg=#d5c4a1,bold] ❐ {session} #[bg=#504945] #[bg=#303030] {tabs}"
          format_right "{swap_layout} {mode}"
          format_space "#[bg=#303030]"

          mode_normal "#[fg=#d5c4a1,bg=#303030] {name} "
          swap_layout_format "#[fg=#d5c4a1] {name} "
          swap_layout_hide_if_empty "true"

          tab_zero_based_index "false"
          tab_normal "#[fg=#282828,bg=#d5c4a1] {index} #[fg=#d5c4a1,bg=#504945] {name} "
          tab_active "#[fg=#d5c4a1,bg=#504945] {index} #[fg=#282828,bg=#bdae93,bold] {name} "
          tab_rename "#[fg=#282828,bg=#bdae93,bold] {index} {name} "
          tab_separator "#[bg=#303030] "
          tab_sync_indicator " <>"
          tab_fullscreen_indicator " []"
          tab_floating_indicator " ⬚"
        }
      }
    '';

    settings = {
      default_mode = "normal";
      default_layout = "compact";
      pane_frames = true;
      auto_layout = true;
      simplified_ui = true;
      mouse_mode = true;
      copy_command = "wl-copy";
      copy_clipboard = "system";
      scroll_buffer_size = 10000;
      show_release_notes = false;

      # tmux-inspired monochrome gray tab bar (matches tmux.nix status colors)
      theme = "tmux";

      themes.tmux = {
        text_unselected = {
          base = 245;
          background = 236;
          emphasis_0 = 243;
          emphasis_1 = 245;
          emphasis_2 = 238;
          emphasis_3 = 237;
        };
        text_selected = {
          base = 235;
          background = 244;
          emphasis_0 = 236;
          emphasis_1 = 238;
          emphasis_2 = 245;
          emphasis_3 = 244;
        };
        ribbon_selected = {
          base = 235;
          background = 244;
          emphasis_0 = 245;
          emphasis_1 = 238;
          emphasis_2 = 246;
          emphasis_3 = 235;
        };
        ribbon_unselected = {
          base = 245;
          background = 238;
          emphasis_0 = 243;
          emphasis_1 = 238;
          emphasis_2 = 245;
          emphasis_3 = 245;
        };
        table_title = {
          base = 246;
          background = 238;
          emphasis_0 = 243;
          emphasis_1 = 245;
          emphasis_2 = 244;
          emphasis_3 = 236;
        };
        table_cell_selected = {
          base = 235;
          background = 244;
          emphasis_0 = 236;
          emphasis_1 = 238;
          emphasis_2 = 245;
          emphasis_3 = 246;
        };
        table_cell_unselected = {
          base = 245;
          background = 236;
          emphasis_0 = 243;
          emphasis_1 = 238;
          emphasis_2 = 237;
          emphasis_3 = 245;
        };
        list_selected = {
          base = 235;
          background = 244;
          emphasis_0 = 236;
          emphasis_1 = 238;
          emphasis_2 = 245;
          emphasis_3 = 246;
        };
        list_unselected = {
          base = 245;
          background = 236;
          emphasis_0 = 243;
          emphasis_1 = 238;
          emphasis_2 = 237;
          emphasis_3 = 245;
        };
        frame_selected = {
          base = 239;
          background = 239;
          emphasis_0 = 239;
          emphasis_1 = 239;
          emphasis_2 = 239;
          emphasis_3 = 239;
        };
        frame_highlight = {
          base = 243;
          background = 243;
          emphasis_0 = 243;
          emphasis_1 = 243;
          emphasis_2 = 243;
          emphasis_3 = 243;
        };
        exit_code_success = {
          base = 245;
          background = 236;
          emphasis_0 = 243;
          emphasis_1 = 245;
          emphasis_2 = 238;
          emphasis_3 = 237;
        };
        exit_code_error = {
          base = 1;
          background = 236;
          emphasis_0 = 243;
          emphasis_1 = 245;
          emphasis_2 = 238;
          emphasis_3 = 237;
        };
        multiplayer_user_colors = {
          player_1 = 245;
          player_2 = 243;
          player_3 = 244;
          player_4 = 246;
          player_5 = 238;
          player_6 = 239;
          player_7 = 1;
          player_8 = 2;
          player_9 = 3;
          player_10 = 4;
        };
      };
    };
  };
}
