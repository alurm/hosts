{
  inputs = {
    opam-nix.url = "github:tweag/opam-nix";

    src = {
      url = "github:talex5/cuekeeper";
      flake = false;
    };
  };

  outputs = {
    self,
    src,
    opam-nix,
  }: {
    packages =
      builtins.mapAttrs (_: opam-nix: {
        cuekeeper = import ./package.nix {inherit src opam-nix;};
      })
      opam-nix.lib;

    nixosModules.default = import ./module.nix self.packages;
  };
}
