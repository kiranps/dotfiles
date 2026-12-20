{pkgs, ...}: {
  environment.sessionVariables.ADB_MDNS_OPENSCREEN = "1";

  environment.packages = with pkgs; [
    android-tools

    (writeShellScriptBin "adb-local" ''
      if [ -z "$1" ]; then
        echo "Usage: adb-local <port>"
        exit 1
      fi

      exec ${android-tools}/bin/adb connect "127.0.0.1:$1"
    '')
  ];
}
