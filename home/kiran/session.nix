{
  pkgs,
  config,
  ...
}: {
  home.sessionVariables = {
    LD_LIBRARY_PATH = "${pkgs.glib}/lib:${pkgs.libheif}/lib:$LD_LIBRARY_PATH";
    PNPM_HOME = "$HOME/.local/share/pnpm";
    NODE_OPTIONS = "--max-old-space-size=512";
    #PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
    PKG_CONFIG_PATH = "${config.home.profileDirectory}/lib/pkgconfig";
    ADB_MDNS_OPENSCREEN = "1";
    PATH =
      "$PATH:"
      + "${config.home.homeDirectory}/.cargo/bin:"
      + "${config.home.homeDirectory}/.local/share/pnpm:"
      + "${config.home.homeDirectory}/.bun/bin:";
  };
}
