{
  src,
  opam-nix,
}: let
  scope = opam-nix.buildOpamProject' {} src {
    # Follow the upstream build instructions here.
    ocaml-base-compiler = "4.14.2";
  };
in
  scope.cuekeeper.overrideAttrs (old: {
    patches = (old.patches or []) ++ [
      ./static-media-types.patch
      ./installable-offline.patch
    ];
    
    postBuild =
      (old.postBuild or "")
      + ''
        cp ${./icon-192.png} server/pwa/icon-192.png
        cp ${./icon-512.png} server/pwa/icon-512.png
        make \
          `# Skip interactively creating a certificate, which would fail.` \
          -o server/conf/server.pem \
          server \
        ;
      '';

    postInstall =
      (old.postInstall or "")
      + ''
        install -Dm755 _build/default/server/main.exe "$out/bin/cuekeeper"
        mkdir -p "$out/share/cuekeeper"
        cp -R _build/static/. "$out/share/cuekeeper"
      '';
  })
