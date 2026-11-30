{
  pkgs,
  config,
  ...
}: {
  home.sessionVariables = {
    LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath [pkgs.glib pkgs.libheif.lib pkgs.stdenv.cc.cc.lib]}:$LD_LIBRARY_PATH";
    PNPM_HOME = "$HOME/.local/share/pnpm";
    NODE_OPTIONS = "--max-old-space-size=512";
    PKG_CONFIG_PATH = "${pkgs.libheif.dev}/lib/pkgconfig:${config.home.profileDirectory}/lib/pkgconfig";
    ADB_MDNS_OPENSCREEN = "1";

    PATH =
      "$PATH:"
      + "${config.home.homeDirectory}/Android/Sdk/emulator:"
      + "${config.home.homeDirectory}/Android/Sdk/build-tools/bin:"
      + "${config.home.homeDirectory}/Android/Sdk/platform-tools:"
      + "${config.home.homeDirectory}/Android/Sdk/cmdline-tools/latest/bin:"
      + "${config.home.homeDirectory}/.cargo/bin:"
      + "${config.home.homeDirectory}/bin:"
      + "${config.home.homeDirectory}/.local/share/pnpm:"
      + "${config.home.homeDirectory}/.bun/bin:"
      + "${config.home.homeDirectory}/.local/share/mise/shims:";
  };
}
