{ pkgs, config, lib, ... }:

{
  services.peertube = {
    enable = true;
    package = pkgs.peertube;

    localDomain = "videos.sene.ovh";

    enableWebHttps = true;
    listenWeb = 443;
    listenHttp = 9000;

    configureNginx = true;

    secrets.secretsFile =
      "/mnt/secrets/peertube_secret";

    database = {
      createLocally = true;
      name = "peertube";
      user = "peertube";
    };

    redis = {
      createLocally = true;
      enableUnixSocket = true;
    };

    settings = {
      listen.hostname = "127.0.0.1";
      log.level = "info";

      # Compléter avec les paramètres historiques
      # SMTP, stockage, transcodage, etc.
    };
  };

  services.nginx.virtualHosts."videos.sene.ovh" = {
    enableACME = true;
    forceSSL = true;
  };

  networking.firewall.allowedTCPPorts = [
    1935 # RTMP
  ];

  # Empêche le lancement avant la restauration
  systemd.services.peertube.unitConfig.ConditionPathExists =
    "/var/lib/peertube/.migration-ready";
}
