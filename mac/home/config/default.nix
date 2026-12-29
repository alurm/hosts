{
  nixpkgs,
  pkgs,
  full-name,
  email,
  ...
}:
{
  # Keep this in case I want to use Neovim.
  nvim."init.lua" = builtins.readFile ./neovim/init.lua;

  yamlfmt.".yamlfmt" = ''
    formatter:
      type: basic
      indentless_arrays: true
      retain_line_breaks: true
  '';

  # Keep this in case I want to use Emacs.
  # emacs."init.el" = builtins.readFile ./emacs/init.el;

  wezterm."wezterm.lua" = builtins.readFile ./wezterm/wezterm.lua;

  fish = import ./fish pkgs;

  direnv.direnvrc = ''
    source ~/.nix-profile/share/nix-direnv/direnvrc
  '';

  git = {
    config = ''
      [init]
      defaultBranch = main

      [user]
      name = ${full-name}
      email = ${email}

      [worktree]
      # Link worktrees and their repository by relative paths,
      # so that a directory containing both can be moved or renamed.
      #
      # To move just a worktree, use git worktree move <from> <to>.
      # If a worktree or the repository was moved with mv, fix the links
      # by running git worktree repair <worktree>... in the repository.
      #
      # Tradeoff: tools that don't support this (such as Git before 2.48)
      # can't open repositories with such worktrees.
      useRelativePaths = true
    '';
    ignore = ''
      .DS_Store

      # Nix

      result

      # Emacs

      *~
      .\#*
      \#*\#
      /TAGS
    '';
  };

  jj."config.toml" = ''
    "$schema" = "https://jj-vcs.github.io/jj/latest/config-schema.json"

    [user]
    name = "${full-name}"
    email = "${email}"

    [ui]
    diff-editor = ":builtin"
    pager = ["less", "-FR"]
    default-command = "log"

    [aliases]
    init = ["git", "init"]
  '';

  helix = {
    "config.toml" = builtins.readFile ./helix/config.toml;
    "languages.toml" = builtins.readFile ./helix/languages.toml;
  };

  mitos = {
    "config.toml" = builtins.readFile ./mitos/config.toml;
    "languages.toml" = builtins.readFile ./mitos/languages.toml;
    themes."light_plus.toml" = builtins.readFile ./mitos/themes/light_plus.toml;
  };

  sqlite3.sqliterc = ''
    .mode box
  '';

  # Keep this for now in case I want to use Ghostty again.
  ghostty.config = builtins.readFile ./ghostty/config;

  nix."registry.json" = builtins.toJSON {
    version = 2;
    flakes = [
      {
        from = {
          type = "indirect";
          id = "nixpkgs";
        };
        to = {
          type = "github";
          owner = "nixos";
          repo = "nixpkgs";
          inherit (nixpkgs) rev;
        };
      }
    ];
  };
}
