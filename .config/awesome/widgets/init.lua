local wibox = require("wibox")
local beautiful = require("beautiful")
local lain = require("lain")

local custom = require("widgets.custom")
local utils = require("widgets.utils")

local c = beautiful.palette
local M = {}

local sep = wibox.widget({
  markup = utils.fg("󰇙", c.fg_dim),
  align = "center",
  valign = "center",
  font = beautiful.fonts.icon(8),
  widget = wibox.widget.textbox,
})

local textclock = wibox.widget({
  format = utils.fg("%H:%M", c.fg, true),
  widget = wibox.widget.textclock,
})

local textdate = wibox.widget({
  format = utils.fg("%d/%b", c.fg, true),
  widget = wibox.widget.textclock,
})

local mem = lain.widget.mem({
  settings = function()
    widget:set_markup(utils.fg(mem_now.used .. "M", c.fg, true))
  end,
})

local cpu = lain.widget.cpu({
  settings = function()
    widget:set_markup(utils.fg(cpu_now.usage .. "%", c.fg, true))
  end,
})

local fs_root = lain.widget.fs({
  timeout = 60,
  settings = function()
    widget:set_markup(utils.fg(fs_now["/"].percentage .. "%", c.fg, true))
  end,
})

local volume = custom.volume({
  timeout = 1,
  settings = function(self)
    local text = self.value
    if self.value == "muted" then
      text = "M"
    end
    self.widget:set_markup(utils.fg(text, c.fg, true))
  end,
})

local updates = custom.checkupdates({
  initial_text = "0",
  settings = function(self)
    self.widget:set_markup(utils.fg(self.count, c.fg, true))
  end,
})

function M.setup(s)
  local primary = s.index == 1
  return {
    layout = wibox.layout.align.horizontal,
    {
      layout = wibox.layout.fixed.horizontal,
      utils.icon("", c.blue, 16),
      utils.spacer(8),
      s.mytaglist,
      utils.spacer(4),
      sep,
    },
    s.mytasklist,
    primary and {
      layout = wibox.layout.fixed.horizontal,
      sep,
      wibox.widget.systray(),
      utils.spacer(4),
      utils.icon("", c.green),
      volume.widget,
      utils.spacer(8),
      utils.icon(" ", c.yellow),
      mem.widget,
      utils.spacer(8),
      utils.icon("󰍛 ", c.red),
      cpu.widget,
      utils.spacer(8),
      utils.icon(" ", c.magenta),
      updates.widget,
      utils.spacer(8),
      utils.icon("󰌽 ", c.cyan),
      fs_root.widget,
      utils.spacer(8),
      utils.icon("󰃭 ", c.blue),
      textdate,
      utils.spacer(8),
      utils.icon("󰥔 ", c.magenta),
      textclock,
      utils.spacer(8),
      s.mylayoutbox,
    } or {
      layout = wibox.layout.fixed.horizontal,
      sep,
      utils.spacer(4),
      s.mylayoutbox,
    },
  }
end

return M
