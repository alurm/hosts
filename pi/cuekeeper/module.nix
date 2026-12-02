cuekeeper-packages: {pkgs, ...}: let
  inherit (cuekeeper-packages.${pkgs.stdenv.hostPlatform.system}) cuekeeper;
in {
  systemd.services.cuekeeper = {
    wantedBy = ["multi-user.target"];

    serviceConfig = {
      DynamicUser = true;

      LoadCredential = [
        "devices:/etc/cuekeeper/devices"
        "server.pem:/etc/cuekeeper/server.pem"
        "server.key:/etc/cuekeeper/server.key"
      ];

      Restart = "on-failure";
      RestartSec = "5s";
    };

    script = ''
      exec ${cuekeeper}/bin/cuekeeper \
        --static-files "${cuekeeper}/share/cuekeeper" \
        --devices "$CREDENTIALS_DIRECTORY/devices" \
        --tls-config $CREDENTIALS_DIRECTORY \
      ;
    '';
  };
}
