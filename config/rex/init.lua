rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+a>c", "client.tab.new")

local function is_vim()
  local ok, p = pcall(rex.block.call, "com.superlogical.terminal", "process", {})
  local name = ok and p and p.foreground and p.foreground.name or ""
  return name:match("^n?vim$") ~= nil or name == "vimdiff" or name == "view"
end

for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
  rex.bind("ctrl+" .. key, function(ctx)
    if is_vim() then return false end
    rex.session.focus_direction{ direction = direction }
    return true
  end)
end
