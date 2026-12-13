# Rex

Config for the [Rex](https://www.superlogical.com/rex/docs) terminal. `mise/config.macos.toml` links this directory to `~/.config/rex` and runs `configure-mac-client.sh` on every `mise bootstrap`.

## What goes where

| File | Holds | Applied by |
|------|-------|------------|
| `init.lua` | Key bindings, key modes, custom actions | `rex config reload` (Rex doesn't watch the file) |
| `display_panes.lua` | tmux `display-panes`: `ctrl+space q` numbers the panes, a digit focuses one | loaded from `init.lua` |
| `configure-mac-client.sh` | Theme, interface and terminal settings of Rex for Mac | `defaults write`; quit and reopen Rex afterwards |

`init.lua` can't set appearance: `rex.set` only takes resume rules today, so the Settings window values live in the app's preferences (`com.superlogical.rex`), which the shell script writes.

## Updating the shell script

The `defaults` keys aren't documented, so read them from the app instead of guessing:

1. Change the setting in Rex's Settings window. Rex writes a key only once it differs from the default.
2. Compare `defaults export com.superlogical.rex -` before and after to find the key and its type.
3. Add a `rex_set` line.

Leave out window and sidebar state that Rex rewrites as you use it (window frames, `sidebarCollapsed`, activity view), and anything that isn't in the Settings window.

## Bindings

`init.lua` mirrors `../tmux/tmux.conf` with `ctrl+space` as the prefix. Rex's built-in `cmd` shortcuts stay alongside it; binding a key replaces only that key.

Differences from tmux that come from Rex itself:

- No `bind -r`: hold an arrow after the prefix to keep resizing.
- No last-pane: `ctrl+space ctrl+space` cycles panes (`pane.focus_previous`); `client.navigate.back` walks focus history across tabs instead.
- No pane-number overlay: `display_panes.lua` puts the numbers in pane labels.
- Lua key functions can't run client actions (`pane.*`, `client.*`) through `rex.invoke`; a `rex.action` has to queue them with `rex.client.queue`.

Useful commands: `rex config check`, `rex keymap`, `rex -C <client> actions`.
