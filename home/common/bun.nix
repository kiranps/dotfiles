{
  pkgs,
  lib,
  ...
}: let
  bunPackages = [
    "@openai/codex@0.179.0"
    "opencode-ai@1.18.35"
    "@open-pencil/cli@0.18.0"
    "@open-pencil/mcp@0.18.0"
    "happy-coder@1.1.9"
  ];
in {
  home.sessionPath = [
    "$HOME/.bun/bin"
  ];

  home.activation.installBunPackages = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run ${pkgs.bun}/bin/bun install -g ${
      lib.escapeShellArgs bunPackages
    }
  '';
}
