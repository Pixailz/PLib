require "PColor"
require "PDefine"

PTheme = PTheme or ISBaseObject:derive("PTheme")

PTheme.List = {
	{ id = "Green", colors = { "Green400", "Green500", "Green600", "Green700" } },
	{ id = "Black", colors = { "Neutral500", "Neutral600", "Neutral700", "Neutral700" } },
	{ id = "Red", colors = { "Red400", "Red500", "Red600", "Red700" } },
	{ id = "Orange", colors = { "Orange400", "Orange500", "Orange600", "Orange700" } },
	{ id = "Yellow", colors = { "Yellow400", "Yellow500", "Yellow600", "Yellow700" } },
	{ id = "Blue", colors = { "Blue400", "Blue500", "Blue600", "Blue700" } },
	{ id = "Purple", colors = { "Purple400", "Purple500", "Purple600", "Purple700" } },
	{ id = "Pink", colors = { "Pink400", "Pink500", "Pink600", "Pink700" } },
}

function PTheme.apply(index)
	local theme = PTheme.List[index] or PTheme.List[1]
	for i, name in ipairs(theme.colors) do
		local color = PColor[name]
		local target = PDefine["PrimaryColor" .. i]
		target.r = color.r
		target.g = color.g
		target.b = color.b
	end
end

function PTheme.setOpacity(percent)
	PDefine.BackgroundColor.a = percent / 100
end
