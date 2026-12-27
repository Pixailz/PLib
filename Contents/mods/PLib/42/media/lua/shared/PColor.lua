PColor = PColor or ISBaseObject:derive("PColor")

function PColor:new(r, g, b, a)
	local o = setmetatable({}, self)
	o.r = r
	o.g = g
	o.b = b
	o.a = a or 1
	return o
end

function PColor.newFromHex(hex)
	hex = hex:gsub("#", "")
    local r = tonumber(hex:sub(1,2), 16) / 255
    local g = tonumber(hex:sub(3,4), 16) / 255
    local b = tonumber(hex:sub(5,6), 16) / 255
    local a = 1
    if #hex == 8 then
        a = tonumber(hex:sub(7,8), 16) / 255
    end
    return PColor:new(r, g, b, a)
end

function PColor:clone()
	return PColor:new(self.r, self.g, self.b, self.a)
end


function PColor:toList(a)
	return {self.r, self.g, self.b, a or self.a}
end

function PColor:toTable(a)
	return {r=self.r, g=self.g, b=self.b, a=a or self.a}
end

function PColor:toHex(a)
    local r = math.floor(self.r * 255 + 0.5)
    local g = math.floor(self.g * 255 + 0.5)
    local b = math.floor(self.b * 255 + 0.5)
    local alpha = math.floor((a or self.a) * 255 + 0.5)
    return string.format("#%02x%02x%02x%02x", r, g, b, alpha)
end

PColor.Colors = require("PColors")

setmetatable(PColor, {
	__index = function (t, k)
		local c = PColor.Colors[k]
		if c then
			if type(c) == "string" then
				return PColor.newFromHex(c)
			else
				return PColor:new(c[1], c[2], c[3], c[4])
			end
		end
		return rawget(PColor, key)
	end,
})