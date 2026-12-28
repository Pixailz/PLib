PGetInputWindow = PGetInputWindow or ISPanel:derive("PGetInputWindow")

local PGIW = PGetInputWindow
local PD = PDefine

local function toNumber(input)
	if type(input) ~= "number" and type(input) ~= "string" then return nil end
	local value = tonumber(input)
	if not value or value ~= value
	or value == math.huge or value == -math.huge
	then
		return nil
	end
	return value
end

local function isInRange(value, min, max)
	return (not min or value >= min) and (not max or value <= max)
end

local function getRangeMessage(key, min, max)
	local message = getText(key)
	if min then message = message .. " min: " .. tostring(min) end
	if max then message = message .. " max: " .. tostring(max) end
	return message
end

local checks = {}

function checks.string(input, min, max)
	if type(input) == "string" and isInRange(#input, min, max) then
		return input
	end
	return nil, getRangeMessage("UI_PLib_InputString", min, max)
end

function checks.number(input, min, max)
	local value = toNumber(input)
	if value and isInRange(value, min, max) then return value end
	return nil, getRangeMessage("UI_PLib_InputNumber", min, max)
end

function checks.integer(input, min, max)
	local value = toNumber(input)
	if value then
		value = math.floor(value)
		if isInRange(value, min, max) then return value end
	end
	return nil, getRangeMessage("UI_PLib_InputInteger", min, max)
end

function checks.location(input)
	local x, y, z
	if type(input) == "table" then
		x, y, z = input.x, input.y, input.z
	elseif type(input) == "string" then
		x, y, z = string.match(input, "^([^,]+),([^,]+),([^,]+)$")
	end
	x = checks.integer(x)
	y = checks.integer(y)
	z = checks.integer(z)
	if x and y and z then
		return {
			x = x + 0.5,
			y = y + 0.5,
			z = z
		}
	end
	return nil, getText("UI_PLib_InputLocation")
end

function PGIW.check(input, inputType, arg1, arg2)
	if not inputType then return input end
	local check = checks[inputType] or inputType
	return check(input, arg1, arg2)
end

function PGIW:new(txt, callback, default, inputType, arg1, arg2)
	local o = ISPanel.new(self,
		PD.ScreenCenterX - (PD.PGIW_Width / 2),
		PD.ScreenCenterY - (PD.PGIW_Height / 2),
		PD.PGIW_Width, PD.PGIW_Height
	)
    o.borderColor = PD.PrimaryColor1
    o.backgroundColor = PD.BackgroundColor
    o.moveWithMouse = true

	o.title = txt
	o.callback = callback
	o.default = default
	o.inputType = inputType
	o.arg1 = arg1
	o.arg2 = arg2
	return o
end

function PGIW:initialise()
	self.titleText = ISLabel:new(
		PD.Margin, PD.Margin, PD.ItemHeight,
		self.title,
		1, 1, 1, 1,
		UIFont.Small, true
	)
	self:addChild(self.titleText)

	self.inputBox = ISTextEntryBox:new(
		self.default or "",
		PD.Margin, PD.Margin + PD.ItemHeight + PD.Padding,
		PD.PGIW_Width - PD.Margin * 2, PD.ItemHeight
	)
	self:addChild(self.inputBox)
	local buttonW = (self.width - (PD.Padding + (PD.Margin * 2))) / 2
	self.cancelButton = ISButton:new(
		PD.Margin, PD.Margin + ((PD.ItemHeight + PD.Padding) * 2),
		buttonW, PD.ItemHeight, getText("UI_Cancel")
	)
	self.cancelButton:enableCancelColor()
	self.cancelButton:setOnClick(PGIW.cancelInputWindow)
	self:addChild(self.cancelButton)

	self.acceptButton = ISButton:new(
		PD.Margin + buttonW + PD.Padding,
		PD.Margin + ((PD.ItemHeight + PD.Padding) * 2),
		buttonW, PD.ItemHeight, getText("UI_Ok")
	)
	self.acceptButton:enableAcceptColor()
	self.acceptButton:setOnClick(PGIW.acceptInputWindow)
	self:addChild(self.acceptButton)

	ISPanel.initialise(self)
end

PGIW.instance = nil

function PGIW.closeInputWindow()
	PGIW.instance:setVisible(false)
	PGIW.instance:removeFromUIManager()
	PGIW.instance = nil
end

function PGIW.openInputWindow(title, callback, default, inputType, arg1, arg2)
	if PGIW.instance then PGIW.closeInputWindow() end
	PGIW.instance = PGIW:new(
		title, callback, default, inputType, arg1, arg2
	)
	PGIW.instance:initialise()
	PGIW.instance:setVisible(true)
	PGIW.instance:addToUIManager()
end

function PGIW.cancelInputWindow()
	PGIW.closeInputWindow()
end

function PGIW.acceptInputWindow()
	local window = PGIW.instance
	local retv, message = PGIW.check(
		window.inputBox:getInternalText(),
		window.inputType, window.arg1, window.arg2
	)
	if retv == nil then
		PLib.N:warn(message)
		return
	end
	window.callback(retv)
	PGIW.closeInputWindow()
end
