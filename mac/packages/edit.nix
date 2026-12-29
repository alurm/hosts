pkgs: (pkgs.writeShellApplication {
  name = "edit";
  text = ''
    exec "$EDITOR" "$@"
  '';
})
