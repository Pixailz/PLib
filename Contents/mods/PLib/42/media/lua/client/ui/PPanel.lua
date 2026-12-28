PPanel = PPanel or ISPanel:derive("PPanel")

function PPanel:new(x, y, width, height)
	local o = ISPanel.new(self, x, y, width, height)
	o.backgroundColor.a = 0
	return o
end
