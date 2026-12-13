# My .dotfiles

A set of applications and their config files + small util scripts.


## First install

Install mise, then let it bootstrap the machine. It clones this repo, links `~/.config/mise` to its `mise/` directory, and applies the setup:

```
curl https://mise.run | sh
~/.local/bin/mise bootstrap --from https://github.com/shotasenga/dotfiles.git \
  --from-dir ~/code/shotasenga/dotfiles --config-dir mise
```

Add `-E extra --save-env` to the bootstrap to include and remember the extra apps.

On Linux, system services come from the `machines` repo; this repo sets up only the user environment there.

### Emacs

You need to manully run `all-the-icons-install-fonts` to render icons properly.

```sh
yes | emacs --batch --eval '(load "~/.emacs.d/init.el")' --eval '(all-the-icons-install-fonts)'
```

## Update and sync

To apply config changes, run `dot` (a small shell script from this repo `bin/dot`). It runs `mise bootstrap` with some flags to keep everything in sync.

```sh
dot
```

NOTE:
- Use `dot` rather than plain `mise bootstrap`. mise can remove symlinks if you run it outside the repo.
- Deleting a package from the config never uninstalls it: run `brew uninstall <name>`, or preview `mise bootstrap packages prune --dry-run`.


## File structure

| path                    | description                                                             |
|-------------------------|-------------------------------------------------------------------------|
| bin/dot                 | Applies config changes; see Tasks                                       |
| mise/config.toml        | Shared setup: links, CLI tools, login shell, the `bootstrap` task       |
| mise/config.macos.toml  | macOS only: Homebrew and App Store packages, preferences, links         |
| mise/config.linux.toml  | Linux only: apt packages                                                |
| mise/config.extra.toml  | Extra apps, applied with `-E extra`                                     |


## Machine specific local settings

### Fish custom config

Create a fish script in the `fish/conf.d/` directory suffixing with `.local.fish`.

### Git attributes

The `.gitconfig` file has `[include]` section with a value `path = ~/.gitconfig.local`. You can put your own attributes in it such as `user.name` and `user.email` thre.

```
[user]
    name = "Your Name"
    email = you@example.com
```

### Executables

All scripts/binaries are in `$HOME/.local/bin`.


