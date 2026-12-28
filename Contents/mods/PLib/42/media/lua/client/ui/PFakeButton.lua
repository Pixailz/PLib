require "PColor"
PFakeButton = PFakeButton or ISButton:derive("PFakeButton")

local PFB = PFakeButton

function PFB:new(x, y, width, height, title)
	local o = ISButton.new(self, x, y, width, height, title)
	o.isButton = false
	o.backgroundColor = PColor.Black:toTable(0)
	o.backgroundColorMouseOver = PColor.Black:toTable(0)
	return o
end
