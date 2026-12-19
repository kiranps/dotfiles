{ pkgs, ... }:
{
  programs.zellij = {
    enable = true;

    # Keep the compact layout and use zjstatus to format numbered tabs.
    extraConfig = ''
      plugins {
        compact-bar location="file:${pkgs.zellijPlugins.zjstatus}" {
          format_left "{tabs}"
          format_right "{swap_layout} #[fg=#8a8a8a] {session} {mode}"
          format_space "#[bg=#303030]"

          mode_normal "#[fg=#8a8a8a,bg=#303030] {name} "
          swap_layout_format "#[fg=#8a8a8a] {name} "
          swap_layout_hide_if_empty "true"

          tab_zero_based_index "false"
          tab_normal "#[fg=#262626,bg=#808080] {index}  #[fg=#8a8a8a,bg=#303030] {name} "
          tab_active "#[fg=#262626,bg=#303030] {index}  #[fg=#262626,bg=#808080,bold] {name} "
          tab_rename "#[fg=#262626,bg=#808080,bold] {index}  {name} "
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
