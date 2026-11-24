local xresources = require("beautiful.xresources")
local gfs = require("gears.filesystem")
local helper = require("helper")

local default = gfs.get_themes_dir() .. "default/"
local home = os.getenv("HOME")
local M = {}

local palette = {
  bg = "#181616",
  bg_dim = "#12120f",
  fg = "#c5c9c5",
  fg_dim = "#727169",
  red = "#c4746e",
  green = "#8a9a7b",
  yellow = "#c4b28a",
  blue = "#8ba4b0",
  magenta = "#a292a3",
  cyan = "#8ea4a2",
  white = "#c8c093",
}

M.fonts = {
  text = function(size)
    return string.format("%s %d", "CommitMono Nerd Font Mono", size)
  end,
  icon = function(size)
    return string.format("%s %d", "Symbols Nerd Font Mono", size)
  end,
}

M.dpi = xresources.apply_dpi
M.palette = palette
M.font = M.fonts.text(9)
M.icon_font = M.fonts.icon(10)

M.bg_normal = palette.bg
M.bg_focus = palette.bg
M.bg_urgent = palette.bg
M.bg_minimize = palette.bg_dim

M.fg_normal = palette.fg
M.fg_focus = palette.fg
M.fg_urgent = palette.red
M.fg_minimize = palette.fg_dim

M.wibar_bg = M.bg_normal
M.wibar_fg = M.fg_normal
M.systray_icon_spacing = 2
M.tasklist_font = M.fonts.text(8)

M.hotkeys_bg = palette.bg
M.hotkeys_border_width = 2
M.hotkeys_border_color = palette.fg_dim
M.hotkeys_modifiers_fg = palette.blue

-- clients
M.useless_gap = 5
M.border_width = 0

-- get a random wallpaper
local wallpapers_dir = home .. "/wallpapers/"
if gfs.is_dir(wallpapers_dir) then
  local wallpapers = helper.list_dir(wallpapers_dir)
  if #wallpapers > 0 then
    M.wallpaper = function()
      return wallpapers_dir .. wallpapers[math.random(#wallpapers)]
    end
  end
else
  M.wallpaper = default .. "background.png"
end

-- load all layout icons from the default theme directory
local layouts_dir = default .. "layouts/"
for _, name in ipairs(helper.list_dir(layouts_dir)) do
  local layout = name:match("^(.*)w%.png$")
  if layout then
    M["layout_" .. layout] = layouts_dir .. name
  end
end

return M
