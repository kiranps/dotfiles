{
  pkgs,
  lib,
  ...
}: let
  cargoPackages = {
    cargo-ndk = "4.1.2";
    uniffi = "0.32.2";
  };
in {
  home.sessionPath = [
    "$HOME/.cargo/bin"
  ];

  home.activation.installCargoPackages = lib.hm.dag.entryAfter ["installMiseTools"] ''
    installed="$(${pkgs.mise}/bin/mise exec rust@stable -- cargo install --list)"

    ${lib.concatStringsSep "\n" (
      lib.mapAttrsToList (name: version: ''
        if ! printf '%s\n' "$installed" | \
          ${pkgs.gnugrep}/bin/grep -Fxq ${lib.escapeShellArg "${name} v${version}:"}; then
          run ${pkgs.mise}/bin/mise exec rust@stable -- \
            cargo install ${name} --version ${version} --locked --quiet
        fi
      '')
      cargoPackages
    )}
  '';
}
