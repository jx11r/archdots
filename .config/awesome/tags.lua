local awful = require("awful")
local beautiful = require("beautiful")
local helper = require("helper")

local c = beautiful.palette
local M = {}

local layouts = {
  awful.layout.suit.max,
  awful.layout.suit.tile,
  awful.layout.suit.tile.bottom,
  awful.layout.suit.floating,
}

local tags = {
  { name = "1", icon = "", color = c.cyan, layout = layouts[2] },
  { name = "2", icon = "", color = c.magenta, layout = layouts[1] },
  { name = "3", icon = "󰆼", color = c.blue, layout = layouts[3] },
  { name = "4", icon = "󰹍", color = c.yellow, layout = layouts[1] },
  { name = "q", icon = "󰈹", color = c.red, layout = layouts[1] },
  { name = "w", icon = "󰇮", color = c.green, layout = layouts[3] },
  { name = "e", icon = "󰝰", color = c.cyan, layout = layouts[2] },
  { name = "r", icon = "", color = c.magenta, layout = layouts[1] },
}

M.setup = function(screen)
  for i, tag in ipairs(tags) do
    awful.tag.add(tag.name, {
      layout = tag.layout,
      screen = screen,
      selected = (i == 1),
    })
  end
end

M.colors = helper.extract_property(tags, "color")
M.icons = helper.extract_property(tags, "icon")
M.keys = helper.extract_property(tags, "name")

awful.layout.layouts = layouts
return M
