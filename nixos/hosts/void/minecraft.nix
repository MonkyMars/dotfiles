{ pkgs, ... }:

let
  serverDir = "/home/monky/data/Games/minecraft/Server";
  memory = "6G";
in
{
  # Minecraft is only reachable over Tailscale
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 25565 ];

  # Named pipe for typing server commands
  systemd.sockets.minecraft = {
    description = "Minecraft server console";
    socketConfig = {
      ListenFIFO = "/run/minecraft.stdin";
      SocketUser = "monky";
      SocketMode = "0600";
      RemoveOnStop = true;
    };
  };

  systemd.services.minecraft = {
    description = "Minecraft Fabric server";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    requires = [ "minecraft.socket" ];
    after = [ "network-online.target" "minecraft.socket" ];
    unitConfig.RequiresMountsFor = serverDir;

    serviceConfig = {
      User = "monky";
      WorkingDirectory = serverDir;
      ExecStart = "${pkgs.jdk17}/bin/java -Xms${memory} -Xmx${memory} -Djava.awt.headless=true -jar fabric-server-launcher.jar nogui";

      Sockets = "minecraft.socket";
      StandardInput = "socket";
      StandardOutput = "journal";
      StandardError = "journal";

      Restart = "on-failure";
      RestartSec = 10;
      SuccessExitStatus = 143;
      TimeoutStopSec = 120;
    };
  };
}
