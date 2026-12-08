-- swayimg (image viewer) for One-Handed Fedora Remix: ~/.config/swayimg/init.lua
-- Read by swayimg 5 and newer (older ones read ~/.config/swayimg/config).
-- gnc-update refreshes this file: keep your own changes in a copy and start
-- swayimg with --config=<your file>. Docs: docs/swayimg.md
--
-- Viewer:  e / d previous / next picture   t / h zoom in / out
--          arrows move a zoomed picture    F12 or BackSpace fit to the window
--          F9 / F10 rotate left / right    F11 full screen
--          Return gallery (thumbnails)     Esc quit
-- Gallery: e h t d move left / down / up / right, Return opens the picture

local v, g = swayimg.viewer, swayimg.gallery

-- swayimg 5.5 renamed a few calls; use whichever this version has.
local function open(dir)
  if v.open then v.open(dir) else v.switch_image(dir) end
end
local function select(dir)
  if g.select then g.select(dir) else g.switch_image(dir) end
end
local function zoom(f)
  local s = v.scale
  if type(s) == "function" then s = s() end
  if type(s) == "number" and s > 0 then v.set_abs_scale(s * f) end
end

-- One setting or key this version doesn't know mustn't stop the others.
local function try(f) pcall(f) end

-- open the picture to fit the window
try(function() v.default_scale = "optimal" end)
try(function() swayimg.text.size = 18 end)

for _, m in ipairs({ v, swayimg.slideshow }) do
  if m and m.on_key then
    try(function() m.on_key("e", function() open("prev") end) end)
    try(function() m.on_key("d", function() open("next") end) end)
  end
end
try(function() v.on_key("t", function() zoom(1.25) end) end)
try(function() v.on_key("h", function() zoom(0.8) end) end)
try(function() v.on_key("F12", function() v.reset() end) end)
try(function() v.on_key("BackSpace", function() v.reset() end) end)
try(function() v.on_key("F9", function() v.rotate(270) end) end)
try(function() v.on_key("F10", function() v.rotate(90) end) end)
try(function() v.on_key("F11", function() swayimg.fullscreen = not swayimg.fullscreen end) end)

try(function() g.on_key("e", function() select("left") end) end)
try(function() g.on_key("h", function() select("down") end) end)
try(function() g.on_key("t", function() select("up") end) end)
try(function() g.on_key("d", function() select("right") end) end)
