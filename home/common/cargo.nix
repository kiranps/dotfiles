{lib, ...}: let
  cargoPackages = {
    cargo-ndk = "4.1.2";
    uniffi = "0.32.2";
  };
in {
  home.sessionPath = [
    "$HOME/.cargo/bin"
  ];

  home.activation.installCargoPackages = lib.hm.dag.entryAfter ["installMiseTools"] ''
    ${lib.concatStringsSep "\n" (
      lib.mapAttrsToList (name: version: ''
        run "$HOME/.local/bin/mise" exec rust@stable -- \
          cargo install ${name} --version ${version} --locked
      '')
      cargoPackages
    )}
  '';
}
