{
  json2dir,
  system,
  writeShellApplication,
}:
writeShellApplication {
  name = "apply-dotfiles";
  text = ''
    cd ~

    # Here's one wrinkle with this general approach:
    # Nix is incapable of representing some filenames this way.
    # E.g. if you want a file with the name "__toString", that won't work.
    # It will fail.
    # Similarly, creating a file named "outPath" will be difficult.
    # The value of "outPath" will substitute the containing attribute set.
    # I don't know what's the full list of such attributes.
    # And I'm not sure it's not going to change.
    # So, be careful.
    
    # We want apply-dotfiles to work on uncommitted changes.
    # --quiet --quiet removes warnings for uncommitted changes.

    nix eval ~/Code/alurm/hosts/mac#home --json --quiet --quiet "$@" |
    ${json2dir.packages.${system}.default}/bin/json2dir
  '';
}
