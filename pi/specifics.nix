# Configuration specific to my setup.
{
  config,
  lib,
  ...
}: {
  time.timeZone = "Asia/Tbilisi";
  networking.hostName = "pi";
  system.stateVersion = "26.05";

  users.users.root.openssh.authorizedKeys.keys = lib.mkIf config.pi.bootstrap [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILTa5MTL2Olu9Tcm9JoWfl7PoTmzHNSzXuGEl9gtzl8r alurm@mac"
  ];

  systemd.services.tiddlypwa.environment = {
    ADMIN_PASSWORD_HASH = "4KOo2AZhFdRK11qOmnGS7OK0-OQFa8YjJCVtYqUUxxY";
    ADMIN_PASSWORD_SALT = "dCfMC9_5uBFW05kbcJhkJSs0UFpSnrQoSnkTc1Uuhh4";
  };

  # Allow adding HTTP shorthand redirects to longer HTTPS services.
  # ssh pi tailscale serve --service svc:<name> --http=80 /etc/<name>.html
  environment.etc = builtins.foldl' (env: service:
    env
    // {
      ${service + ".html"}.text = ''
        <!doctype html>
        <meta http-equiv="refresh" content="0; url=${
          lib.escapeXML "https://${service}.snakebird-roach.ts.net/${
            {
              tiddlypwa = "uEHetMwBRLwVsGlC4V2a1/app.html";
              cuekeeper = "";
            }.${
              service
            }
          }"
        }">
      '';
    }) {} ["tiddlypwa" "cuekeeper"];
}
