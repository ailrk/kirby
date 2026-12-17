{ config, lib, pkgs, ... }:
with
lib;
let
  cfg = config.kirby.service.tailscale;

  # tailscaled runs as a *user* service in userspace-networking mode: no root,
  # no TUN device. Other devices can reach this one directly (incoming
  # connections are forwarded to localhost). Going out to other devices works
  # through `tailscale nc` (see tssh) or the SOCKS5/HTTP proxy on proxyPort.
  socket = "\${XDG_RUNTIME_DIR}/tailscale/tailscaled.sock";

  # The CLI defaults to /run/tailscale/tailscaled.sock; point it at ours.
  cli = pkgs.writeShellScriptBin "tailscale" ''
    exec ${cfg.package}/bin/tailscale --socket="${socket}" "$@"
  '';

  # ssh to another tailnet device: tssh home-pc
  tssh = pkgs.writeShellScriptBin "tssh" ''
    exec ssh -o ProxyCommand="${cli}/bin/tailscale nc %h %p" "$@"
  '';
in
{
  options.kirby.service.tailscale = {
    enable = mkEnableOption "Tailscale (userspace networking, user service)";
    package = mkOption {
      type = types.package;
      default = pkgs.tailscale;
    };
    proxyPort = mkOption {
      type = types.port;
      default = 1055;
      description = "localhost port for the SOCKS5 and HTTP proxy into the tailnet";
    };
  };

  config = mkIf cfg.enable {
    home.packages = [ cli tssh ];

    systemd.user.services.tailscaled = {
      Unit = {
        Description = "Tailscale node agent (userspace networking)";
        After = [ "network-online.target" ];
      };
      Service = {
        ExecStart = concatStringsSep " " [
          "${cfg.package}/bin/tailscaled"
          "--tun=userspace-networking"
          "--statedir=%S/tailscale"
          "--socket=%t/tailscale/tailscaled.sock"
          "--socks5-server=localhost:${toString cfg.proxyPort}"
          "--outbound-http-proxy-listen=localhost:${toString cfg.proxyPort}"
        ];
        RuntimeDirectory = "tailscale";
        StateDirectory = "tailscale";
        Restart = "on-failure";
        Type = "notify";
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
    };
  };
}
