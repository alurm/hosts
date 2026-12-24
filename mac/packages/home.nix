{
  pkgs,
  home,
}:
pkgs.writeTextDir "share/home-dependencies.json" (builtins.toJSON home)
