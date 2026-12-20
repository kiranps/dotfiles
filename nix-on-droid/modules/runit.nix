{
  config,
  pkgs,
  lib,
  ...
}: let
  cfg = config.services.runit;

  serviceDefinitions = pkgs.linkFarm "runit-services" (
    lib.mapAttrsToList (name: service: {
      inherit name;
      path = pkgs.runCommand "runit-${name}" {} ''
        mkdir -p $out
        ln -s ${pkgs.writeShellScript "${name}-run" ''
          exec ${service.command}
        ''} $out/run
      '';
    }) (lib.filterAttrs (_: service: service.enable) cfg.services)
  );
in {
  options.services.runit = {
    enable = lib.mkEnableOption "runit service supervisor";

    services = lib.mkOption {
      default = {};

      type = lib.types.attrsOf (lib.types.submodule {
        options = {
          enable = lib.mkEnableOption "service";

          command = lib.mkOption {
            type = lib.types.str;
            description = "Service foreground command";
          };
        };
      });
    };
  };

  config = lib.mkIf cfg.enable {
    environment.packages = [
      pkgs.runit

      (pkgs.writeShellScriptBin "services-start" ''
        export SVDIR="$HOME/.local/share/runit"
        mkdir -p "$SVDIR"

        for service in ${serviceDefinitions}/*; do
          [ -d "$service" ] || continue

          name="$(basename "$service")"

          mkdir -p "$SVDIR/$name"
          ln -sfn "$service/run" "$SVDIR/$name/run"
        done

        exec ${pkgs.runit}/bin/runsvdir "$SVDIR"
      '')
    ];

    environment.sessionVariables = {
      SVDIR = "$HOME/.local/share/runit";
    };
  };
}
