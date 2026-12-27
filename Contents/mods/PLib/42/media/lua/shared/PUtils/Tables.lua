function PUtils.deepCopy(value)
	if type(value) ~= "table" then return value end
	local copy = {}
	for key, entry in pairs(value) do
		copy[key] = PUtils.deepCopy(entry)
	end
	return copy
end
