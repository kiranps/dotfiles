{
  config,
  pkgs,
  ...
}: {
  xdg.desktopEntries = {
    openpencil = {
      name = "OpenPencil";
      genericName = "Design Editor";
      comment = "Open-source design editor";
      exec = ''${pkgs.appimage-run}/bin/appimage-run "${config.home.homeDirectory}/Applications/OpenPencil_0.18.0_amd64.AppImage"'';
      terminal = false;
      categories = ["Graphics" "Development"];
    };
  };
}
