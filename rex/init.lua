-- Rex reads this at server start; apply edits with `rex config reload`.
-- Bindings follow ../tmux/tmux.conf: ctrl+space is the prefix.

local function prefix(key, action, args)
  rex.bind("ctrl+space>" .. key, action, args)
end

-- Rex's defaults are the other way round
rex.bind("cmd+k", "pane.go_to")
rex.bind("cmd+p", "session.switch")

-- ctrl+space is captured here, so this passes it on to tmux or another program in the pane
prefix("space", "pane.send_key", { key = "ctrl+space" })

prefix("shift+\\", "pane.split", { direction = "right" })
prefix("-", "pane.split", { direction = "down" })

prefix("ctrl+space", "pane.focus_previous")
prefix("h", "pane.focus", { direction = "left" })
prefix("j", "pane.focus", { direction = "down" })
prefix("k", "pane.focus", { direction = "up" })
prefix("l", "pane.focus", { direction = "right" })

require("display_panes")
prefix("q", "display_panes")

-- Rex has no tmux `bind -r`; hold the arrow to keep resizing
for _, direction in ipairs({ "left", "down", "up", "right" }) do
  prefix(direction, "pane.resize", { direction = direction })
end

prefix("g", "pane.go_to")
prefix("ctrl+t", "pane.rename")
prefix("ctrl+r", "client.config.reload")

-- tmux defaults the tmux config relies on
prefix("c", "client.tab.new")
prefix("n", "client.tab.next")
prefix("p", "client.tab.previous")
for i = 1, 9 do
  prefix(tostring(i), "client.tab.goto", { index = i })
end
prefix(",", "client.tab.rename")
prefix("z", "pane.zoom")
prefix("x", "pane.close")
prefix("[", "pane.copy_mode.enter")
