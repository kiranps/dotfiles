{...}: {
  programs.mise = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = false;

    globalConfig = {
      tools = {
        node = "lts";
        bun = "latest";
        python = "latest";
        go = "latest";
        rust = "stable";
      };

      settings = {
        python.compile = false;
        node.compile = false;
        experimental = true;
      };
    };
  };
}
