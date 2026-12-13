# My .dotfiles

A set of applications and their config files + small util scripts.


## Instruction

Install mise, then let it clone this repo, link `~/.config/mise` to its `mise/` directory, and apply the setup:

```
curl https://mise.run | sh
~/.local/bin/mise bootstrap --from https://github.com/shotasenga/dotfiles.git \
  --from-dir ~/code/shotasenga/dotfiles --config-dir mise
xc emacs
```

Add `-E extra --save-env` to the bootstrap to include and remember the extra apps.

On Linux, system services come from the `machines` repo; this repo sets up only the user environment there.

## File structure

| path                    | description                                                             |
|-------------------------|-------------------------------------------------------------------------|
| bin/dot                 | Applies config changes; see Tasks                                       |
| mise/config.toml        | Shared setup: links, CLI tools, login shell, the `bootstrap` task       |
| mise/config.macos.toml  | macOS only: Homebrew and App Store packages, preferences, links         |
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


## Tasks

### Bootstrap

Apply config changes: pull this repo, update mise, install what is missing, upgrade installed packages and tools, and create links. `dot` runs `mise bootstrap --self-update --update --upgrade`; add `--dry-run` to preview.

To add a package, put it in the config, or run `mise bootstrap packages use -p ~/.config/mise/config.macos.toml brew-cask:<name>`. Deleting a package from the config never uninstalls it: run `brew uninstall <name>`, or preview `mise bootstrap packages prune --dry-run`.

```sh
dot
```

### Emacs

You need to manully run `all-the-icons-install-fonts` to render icons properly.

```sh
yes | emacs --batch --eval '(load "~/.emacs.d/init.el")' --eval '(all-the-icons-install-fonts)'
```
