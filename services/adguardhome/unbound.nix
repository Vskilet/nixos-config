{ ... }:

{
  services.unbound = {
    enable = true;
    enableRootTrustAnchor = true;
    resolveLocalQueries = true;
    settings = {
      server = {
        access-control = [
          "127.0.0.0/8 allow"
        ];
        interface = [
          "127.0.0.1"
        ];
        port = 53;
        harden-dnssec-stripped = true;
        hide-identity = true;
        hide-version = true;
        msg-cache-size = "32m";
        prefetch = true;
        qname-minimisation = true;
        rrset-cache-size = "64m";
      };
    };
  };
}
