{ config, lib, pkgs, inputs, ... }:
with
lib;
let
  cfg = config.kirby.program.zerostack;
in
{
  # zerostack is a non-flake input; it ships its HM module and package under nix/.
  imports = [ "${inputs.zerostack}/nix/module/home-manager.nix" ];

  options.kirby.program.zerostack = {
    enable = mkEnableOption "Enable zerostack ";
  };

  config = mkIf cfg.enable {
    programs.zerostack = {
      enable = true;
      # Wrap the binary so GEMINI_API_KEY is read from the sops secret at
      # runtime; the key never lands in the world-readable Nix store.
      package =
        let
          zerostack = pkgs.callPackage "${inputs.zerostack}/nix/package/zerostack.nix" { };
          keyFile = config.sops.secrets.GEMINI_API_KEY.path;
        in
        pkgs.symlinkJoin {
          name = "zerostack-wrapped";
          paths = [ zerostack ];
          nativeBuildInputs = [ pkgs.makeWrapper ];
          postBuild = ''
            wrapProgram $out/bin/zerostack \
              --run 'if [ -z "''${GEMINI_API_KEY:-}" ] && [ -r "${keyFile}" ]; then export GEMINI_API_KEY="$(cat "${keyFile}")"; fi'
          '';
          meta.mainProgram = "zerostack";
        };
      settings = {
        provider = "gemini";
        model = "gemini-3.8-flash";
      };
    };
  };
}
