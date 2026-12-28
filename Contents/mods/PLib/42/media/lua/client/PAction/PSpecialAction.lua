PSpecialAction = PSpecialAction or ISBaseObject:derive("PSpecialAction")

local definitions = {
	Wait = {
		valueKey = "Minutes",
		titleKey = "UI_PLib_SpecialActionWait",
		input = { "integer", 1, 525600 },
		create = function(player, minutes)
			return PWaitAction:new(player, minutes)
		end,
	},
	Repeat = {
		valueKey = "Count",
		titleKey = "UI_PLib_SpecialActionRepeat",
		input = { "integer", 1, 10000 },
	},
	PathFind = {
		valueKey = "Location",
		titleKey = "UI_PLib_SpecialActionPathFind",
		input = { "location" },
		create = function(player, location)
			return PISPathFindAction:new(player, {
				"LocationF", location.x, location.y, location.z
			})
		end,
	}
}

function PSpecialAction:new(actionSubType, value)
	local definition = definitions[actionSubType]
	if not definition then return nil end

	local o = {}
	setmetatable(o, self)
	self.__index = self
	o.Kind = "Special"
	o.ActionType = "Special"
	o.ActionSubType = actionSubType
	o.ActionName = getText(definition.titleKey)
	o.ActionArgsSerialized = {
		[definition.valueKey] = value,
	}
	return o
end

function PSpecialAction.wait(minutes)
	return PSpecialAction:new("Wait", minutes)
end

function PSpecialAction.repeatPrevious(totalCount)
	return PSpecialAction:new("Repeat", totalCount)
end

function PSpecialAction.pathFind(location)
	return PSpecialAction:new("PathFind", location)
end

function PSpecialAction.getInput(actionSubType)
	return unpack(definitions[actionSubType].input)
end

function PSpecialAction:getValue()
	local definition = definitions[self.ActionSubType]
	if not definition or not self.ActionArgsSerialized then return nil end
	local value = PGetInputWindow.check(
		self.ActionArgsSerialized[definition.valueKey],
		unpack(definition.input)
	)
	return value
end

function PSpecialAction:isSupported()
	return self:getValue() ~= nil
end

function PSpecialAction:getSerialized()
    return {
        Kind = self.Kind,
        ActionSubType = self.ActionSubType,
        ActionArgsSerialized = self.ActionArgsSerialized,
    }
end

function PSpecialAction.newFromSerialized(serialized)
	if type(serialized) ~= "table"
	or type(serialized.ActionArgsSerialized) ~= "table"
	then
		return nil
	end

	local definition = definitions[serialized.ActionSubType]
	if not definition then return nil end

	local action = PSpecialAction:new(
		serialized.ActionSubType,
		serialized.ActionArgsSerialized[definition.valueKey]
	)
	if not action:isSupported() then return nil end
	return action
end

function PSpecialAction:renew(player)
	local value = self:getValue()
	if value == nil then
		self.deserializeError = "Invalid special action arguments"
		return nil
	end

	local create = definitions[self.ActionSubType].create
	return create and create(player, value)
end
