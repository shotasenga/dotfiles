-- tmux display-panes: number the panes of the current window in their labels,
-- then a digit focuses that pane and Escape cancels; either one removes the numbers.
local PANE_NUMBER = "^%d+: "

local function panes_of_window_with(block_id)
  local view = assert(rex.session.view{})
  for _, window in ipairs(view.windows or {}) do
    for _, layer in ipairs(window.layers or {}) do
      if layer.kind == "tiled" then
        for _, block in ipairs(layer.blocks) do
          if block.block_id == block_id then return layer.blocks end
        end
      end
    end
  end
  return {}
end

local function show_pane_numbers(panes, shown)
  for i, pane in ipairs(panes) do
    local label = pane.label:gsub(PANE_NUMBER, "")
    if shown then label = i .. ": " .. label end
    rex.session.set_block_label{ block_id = pane.block_id, label = label }
  end
end

rex.action{
  name = "display_panes",
  title = "Display Pane Numbers",
  run = function(ctx)
    show_pane_numbers(panes_of_window_with(ctx.block_id), true)
    rex.client.queue("client.mode.enter", { name = "panes", once = true })
  end,
}

rex.action{
  name = "focus_pane_number",
  title = "Focus Pane by Number",
  run = function(ctx, args)
    local panes = panes_of_window_with(ctx.block_id)
    show_pane_numbers(panes, false)
    local pane = panes[args.index]
    if pane then rex.session.focus_block{ block_id = pane.block_id } end
  end,
}

rex.action{
  name = "hide_pane_numbers",
  title = "Hide Pane Numbers",
  run = function(ctx)
    show_pane_numbers(panes_of_window_with(ctx.block_id), false)
  end,
}

rex.mode("panes", { exclusive = true })
for i = 1, 9 do
  rex.bind("panes/" .. i, "focus_pane_number", { index = i })
end
rex.bind("panes/escape", "hide_pane_numbers")
