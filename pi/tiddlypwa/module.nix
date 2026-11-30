src: {
  pkgs,
  lib,
  config,
  ...
}: {
  systemd.services.tiddlypwa = {
    wantedBy = ["multi-user.target"];

    serviceConfig = {
      DynamicUser = true;
      StateDirectory = "tiddlypwa";
      RuntimeDirectory = "tiddlypwa";
      WorkingDirectory = "/var/lib/tiddlypwa";
      Restart = "on-failure";
      RestartSec = "5s";
    };

    script = ''
      DENO_DIR=deno \
      exec ${pkgs.deno}/bin/deno run \
      --frozen \
      --allow-env \
      --allow-read=".,$RUNTIME_DIRECTORY" \
      --allow-write=".,$RUNTIME_DIRECTORY" \
      ${src}/server/run.ts \
      --db tiddly.db \
      --socket "$RUNTIME_DIRECTORY/http.sock" \
      ;
    '';
  };
}
