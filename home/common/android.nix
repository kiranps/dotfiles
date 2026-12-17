#{
#pkgs,
#config,
#...
#}: {
#home.packages = with pkgs; [
#android-studio
#watchman
#openjdk17
#gradle
#];
#home.sessionVariables = {
#ANDROID_HOME = "${config.home.homeDirectory}/Android/Sdk";
#ANDROID_NDK_HOME = "${config.home.homeDirectory}/Android/Sdk/ndk/30.0.15729638";
#};
#}
{
  pkgs,
  config,
  ...
}: let
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    toolsVersion = null;
    buildToolsVersions = [];
    platformVersions = [];

    includeEmulator = false;
    includeSystemImages = false;
    includeCmake = false;
    includeNDK = false;
    includeSources = false;
    useGoogleAPIs = false;
    useGoogleTVAddOns = false;
    includeExtras = [];
    #cmdLineToolsVersion = "22.0.0";
    #platformToolsVersion = "37.0.1";
    #buildToolsVersions = ["36.0.0"];
    #platformVersions = ["36"];
    #abiVersions = ["arm64-v8a"];
    #ndkVersions = ["30.0.15729638"];
  };

  sdkRoot = "${config.home.homeDirectory}/Android/Sdk";
in {
  nixpkgs.config = {
    allowUnfree = true;
    android_sdk.accept_license = true;
  };
  home.packages = with pkgs; [
    androidComposition.androidsdk
    openjdk17
    gradle
    watchman
  ];

  home.sessionVariables = {
    ANDROID_HOME = sdkRoot;
    ANDROID_SDK_ROOT = sdkRoot;
    ANDROID_NDK_HOME = "${sdkRoot}/ndk/30.0.15729638";
    JAVA_HOME = "${pkgs.openjdk17.home}"; # optional
  };

  home.sessionPath = [
    "${sdkRoot}/platform-tools"
    "${sdkRoot}/cmdline-tools/latest/bin"
  ];
}
#android sdk install cmdline-tools/22.0.
#android sdk install platform-tools
#android sdk install build-tools/36.0.0
#android sdk install platforms/android-36
#android sdk install ndk/30.0.15729638
