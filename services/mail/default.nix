{ lib, config, pkgs, ... }:

with lib;

{
  mailserver = {
    enable = true;
    fqdn = "mail.sene.ovh";
    domains = [ "sene.ovh" "stech.ovh" ];
    messageSizeLimit = 26214400;
    virusScanning = false;

    # A list of all login accounts. To create the password hashes, use
    # mkpasswd -m sha-512 "super secret password"
    accounts = {
      "victor@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/victor.hash";
        aliases = [
          "contact@sene.ovh"
          "admin@sene.ovh"
        ];
        sieveScript = ''
          require "fileinto";

          if header :contains "X-Spam" "YES" {
              fileinto "Junk";
              stop;
          }
        '';
      };
      "constance@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/constance.hash";
        aliases = [
          "constance.prowin@sene.ovh"
        ];
      };
      "prunille@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/prunille.hash";
      };
      "eline@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/eline.hash";
      };
      "sono.cb@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/sono.cb.hash";
      };
      "nextcloud@sene.ovh" = {
        hashedPasswordFile = "/mnt/secrets/mail/nextcloud.hash";
        sendOnly = true;
      };

    };

    listeners = {
      imap.enable = false;
      imaps.enable = true;
      pop3.enable = false;
      pop3s.enable = false;
      submission.enable = false;
      submissions.enable = true;
      manageSieve.enable = false;
    };

    stateVersion = 5;

    # Certificate setup
    x509.useACMEHost = config.mailserver.fqdn;
  };

  services.nginx.virtualHosts.${config.mailserver.fqdn} = {
    enableACME = true;
    forceSSL = true;
  };
}

