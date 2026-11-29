-- Example config for Swayimg.
-- This file contains the default configuration used by the application.
-- Written against the Swayimg 5.7 Lua API: config values are plain fields,
-- actions are functions. Text schemes use the `.text` field, gallery
-- navigation uses select(), zooming uses on_scroll(), and runtime state such
-- as title/status/mode is set through fields.

-- The viewer searches for the config file in the following locations:
-- 1. $XDG_CONFIG_HOME/swayimg/init.lua
-- 2. $HOME/.config/swayimg/init.lua
-- 3. $XDG_CONFIG_DIRS/swayimg/init.lua
-- 4. /etc/xdg/swayimg/init.lua

-- General config
swayimg.mode = "viewer"                -- mode at startup
swayimg.antialiasing = false           -- anti-aliasing
swayimg.exif_orientation = true        -- image orientation by EXIF
swayimg.dnd_button = "MouseRight"      -- drag-and-drop mouse button
swayimg.overlay = true                 -- window overlay mode

-- Image list configuration
swayimg.imagelist.order = "mtime"      -- list order
swayimg.imagelist.reverse = true       -- reverse order
swayimg.imagelist.recursive = false    -- recursive directory reading
swayimg.imagelist.adjacent = true      -- add adjacent files from same dir
swayimg.imagelist.fsmon = true         -- enable file system monitoring

-- Text overlay configuration
swayimg.text.visible = false           -- don't show text at startup
swayimg.text.font = "monospace"        -- font name
swayimg.text.size = 24                 -- font size in pixels
swayimg.text.spacing = 0               -- line spacing
swayimg.text.padding = 10              -- padding from window edge
swayimg.text.color = 0xffcccccc        -- foreground text color
swayimg.text.background = 0x00000000   -- text background color
swayimg.text.shadow = 0x0d000000       -- text shadow color
swayimg.text.timeout = 5               -- layer hide timeout
swayimg.text.status_timeout = 3        -- status message hide timeout

-- Image viewer mode
swayimg.viewer.default_scale = "optimal"     -- default image scale
swayimg.viewer.default_position = "center"   -- default image position
swayimg.viewer.drag_button = "MouseLeft"     -- mouse button to drag image
swayimg.viewer.set_window_background(0xff000000)              -- window background color
swayimg.viewer.set_image_chessboard(20, 0xff333333, 0xff4c4c4c) -- chessboard
swayimg.viewer.autopos = "center"            -- center images smaller than the window
swayimg.viewer.loop = true                   -- enable image list loop mode
swayimg.viewer.preload = 32                  -- number of images to preload
swayimg.viewer.history = 32                  -- number of the history cache
swayimg.viewer.mark_color = 0xff808080       -- mark icon color
swayimg.viewer.text = {                      -- text layer scheme
  topleft = {
    "File: {name}",
    "Format: {format}",
    "File size: {sizehr}",
    "File time: {time}",
    "EXIF date: {meta.Exif.Photo.DateTimeOriginal}",
    "EXIF camera: {meta.Exif.Image.Model}"
  },
  topright = {
    "Image: {list.index} of {list.total}",
    "Frame: {frame.index} of {frame.total}",
    "Size: {frame.width}x{frame.height}"
  },
  bottomleft = {
    "Scale: {scale}"
  }
}

-- Key and mouse bindings in viewer mode:

swayimg.viewer.on_key("q", function()
  swayimg.exit()
end)

swayimg.viewer.on_key("i", function()
  swayimg.text.visible = not swayimg.text.visible
end)

swayimg.viewer.on_mouse("MouseMiddle", function()
  swayimg.exit()
end)

swayimg.viewer.on_mouse("MouseExtra", function()
  swayimg.viewer.open("next")
end)

swayimg.viewer.on_mouse("MouseSide", function()
  swayimg.viewer.open("prev")
end)

swayimg.viewer.on_key("j", function()
  swayimg.viewer.open("next")
end)

swayimg.viewer.on_key("k", function()
  swayimg.viewer.open("prev")
end)

swayimg.viewer.on_key("r", function()
  swayimg.viewer.set_fix_scale("real")
  swayimg.viewer.default_scale = "real"
end)

swayimg.viewer.on_key("z", function()
  swayimg.viewer.set_fix_scale("optimal")
  swayimg.viewer.default_scale = "optimal"
end)

swayimg.viewer.on_key("x", function()
  swayimg.viewer.set_fix_scale("width")
  swayimg.viewer.default_scale = "width"
end)

swayimg.viewer.on_key("c", function()
  swayimg.viewer.set_fix_scale("height")
  swayimg.viewer.default_scale = "height"
end)

swayimg.viewer.on_key("e", function()
  swayimg.viewer.set_fix_scale("keep")
  swayimg.viewer.default_scale = "keep"
end)

-- Scroll wheel zoom: scroll up zooms in, scroll down zooms out.
swayimg.viewer.on_scroll(function(kmods, horizontal, vertical)
  if vertical and vertical ~= 0 then
    swayimg.viewer.scale = swayimg.viewer.scale - vertical * 0.05
  end
end)

-- Gallery mode
swayimg.gallery.aspect = "fill"               -- thumbnail aspect ratio
swayimg.gallery.thumb_size = 200              -- thumbnail size in pixels
swayimg.gallery.padding_size = 5              -- padding between thumbnails
swayimg.gallery.border_size = 5               -- border size for selected thumbnail
swayimg.gallery.border_color = 0xffaaaaaa     -- border color for selected thumbnail
swayimg.gallery.selected_scale = 1.15         -- scale for selected thumbnail
swayimg.gallery.selected_color = 0xff404040   -- background color for selected thumbnail
swayimg.gallery.unselected_color = 0xff202020 -- background color for unselected thumbnail
swayimg.gallery.window_color = 0xff000000     -- window background color
swayimg.gallery.cache = 128                   -- number of thumbnails stored in memory
swayimg.gallery.preload = false               -- preloading invisible thumbnails
swayimg.gallery.pstore = false                -- enable persistent storage for thumbnails
swayimg.gallery.text = {                      -- text layer scheme
  topleft = {
    "File: {name}"
  },
  topright = {
    "{list.index} of {list.total}"
  }
}

-- Key and mouse bindings in gallery mode:

-- bind Enter key to open image in viewer
swayimg.gallery.on_key("Return", function()
  swayimg.mode = "viewer"
end)
-- bind the left arrow key to select thumbnail on the left side
swayimg.gallery.on_key("j", function()
  swayimg.gallery.select("down")
end)
swayimg.gallery.on_key("k", function()
  swayimg.gallery.select("up")
end)
swayimg.gallery.on_key("h", function()
  swayimg.gallery.select("left")
end)
swayimg.gallery.on_key("l", function()
  swayimg.gallery.select("right")
end)

--
-- Other configuration examples
--

-- force set scale mode on window resize (useful for tiling compositors)
swayimg.on_window_resize(function()
  swayimg.viewer.set_fix_scale("optimal")
end)

-- bind the Delete key in slide show mode to delete the current file and display a status message
swayimg.viewer.on_key("Shift+Delete", function()
  local image = swayimg.viewer.get_image()
  if image then
    os.execute("trash "..image.path)
    local filename = image.path:match("([^/]+)$")
    swayimg.text.status = "removed "..filename
  end
end)

-- set a custom window title in gallery mode
swayimg.gallery.on_image_change(function()
  local image = swayimg.gallery.get_image()
  if image then
    swayimg.title = "Swayimg: "..image.path
  end
end)

-- vi:ts=4
