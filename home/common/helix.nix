{pkgs, ...}: {
  programs.helix = {
    enable = true;
    defaultEditor = true;
    settings = {
      theme = "gruvbox";
      editor = {
        line-number = "relative";
        mouse = true;
        cursorline = true;
        bufferline = "multiple";
        true-color = true;
        indent-guides.render = true;
        color-modes = true;
        soft-wrap.enable = true;
      };
    };
    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = "${pkgs.alejandra}/bin/alejandra";
        }
        {
          name = "rust";
          auto-format = true;
        }
        {
          name = "python";
          auto-format = true;
        }
        {
          name = "lua";
          auto-format = true;
        }
      ];
    };
  };
}
