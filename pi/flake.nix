{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
    # nixpkgs isn't used as an input override here to avoid recompiling the kernel.
    nixos-raspberrypi.url = "github:nvmd/nixos-raspberrypi/main";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rex.url = "https://pkgs.superlogical.com/rex/nix/stable.tar.gz";

    tiddlypwa.url = ./tiddlypwa;
    cuekeeper.url = ./cuekeeper;
    tsoping = {
      url = "github:alurm/tsoping";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixos-raspberrypi,
    disko,
    tiddlypwa,
    cuekeeper,
    rex,
    tsoping,
  }: {
    packages = cuekeeper.packages;

    nixosConfigurations = {
      bootstrap = self.nixosConfigurations.pi.extendModules {
        modules = [{pi.bootstrap = true;}];
      };

      pi = nixos-raspberrypi.lib.nixosSystem {
        inherit nixpkgs;
        modules = [
          nixos-raspberrypi.nixosModules.raspberry-pi-5.base
          disko.nixosModules.disko

          rex.nixosModules.default

          ./disk.nix
          ./configuration.nix
          ./specifics.nix
          ./bootstrap.nix

          tiddlypwa.nixosModules.default
          cuekeeper.nixosModules.default
          tsoping.nixosModules.default
        ];
      };
    };
  };
}
