{ pkgs, config, lib, ... }:

{
  services.freshrss = {
    enable = true;
    baseUrl = "https://freshrss.sene.ovh";
    database = {
      host = "/run/postgresql";
      name = "freshrss";
      type = "pgsql";
    };
    defaultUser = "freshrss";
    language = "en";
    passwordFile = "/mnt/secrets/freshrss";
    virtualHost = "freshrss.sene.ovh";
    webserver = "nginx";
  };

  services.postgresql = {
    ensureDatabases = [ "${toString(config.services.freshrss.database.name)}" ];
    ensureUsers = [{
      name = "${toString(config.services.freshrss.database.name)}";
      ensureDBOwnership = true;
    }];
  };

  services.nginx.virtualHosts."${toString(config.services.freshrss.virtualHost)}" = {
    enableACME = true;
    forceSSL = true;
    locations."/" = {
      extraConfig = ''
        auth_request_set $cookie $upstream_http_set_cookie;
        add_header Set-Cookie $cookie;
      '';
    };
    extraConfig = ''
      include ${toString(config.environment.etc."nginx-sso_auth.inc".source)};
    '';
  };
}
