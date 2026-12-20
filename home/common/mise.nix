{...}: {
  programs.mise = {
    enable = true;
    enableZshIntegration = true;
    enableBashIntegration = false;

    globalConfig = {
      tools = {
        node = "lts";
        bun = "latest";
        python = "3.14";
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
