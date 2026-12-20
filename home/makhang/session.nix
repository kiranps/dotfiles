{
  pkgs,
  config,
  ...
}: {
  home.sessionVariables = {
    LD_LIBRARY_PATH = "${pkgs.lib.makeLibraryPath [pkgs.glib pkgs.libheif.lib pkgs.stdenv.cc.cc.lib]}:$LD_LIBRARY_PATH";
    NODE_OPTIONS = "--max-old-space-size=512";
    PKG_CONFIG_PATH = "${pkgs.libheif.dev}/lib/pkgconfig:${config.home.profileDirectory}/lib/pkgconfig";
    ADB_MDNS_OPENSCREEN = "1";

    PATH = "$PATH:${config.home.homeDirectory}/bin";
  };
}
