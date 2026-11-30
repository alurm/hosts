{
  inputs.src = {
    flake = false;
    url = "git+https://codeberg.org/valpackett/tiddlypwa?ref=release";
  };

  outputs = {src, ...}: {
    nixosModules.default = import ./module.nix src;
  };
}
