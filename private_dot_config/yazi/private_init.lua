require("full-border"):setup()

-- ~/.config/yazi/init.lua
require("relative-motions"):setup({ show_numbers = "relative", show_motion = true, enter_mode = "first" })

function Linemode:size_and_mtime()
	local time = math.floor(self._file.cha.mtime or 0)
	local date = time > 0 and os.date("%Y-%m-%d %H:%M", time) or ""

	local size = self._file:size()
	size = size and ya.readable_size(size) or "-"

	return string.format("%8s  %s", size, date)
end
