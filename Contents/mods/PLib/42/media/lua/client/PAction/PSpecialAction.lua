PSpecialAction = PSpecialAction or ISBaseObject:derive("PSpecialAction")

local definitions = {
	Wait = {
		valueKey = "Minutes",
		titleKey = "UI_PLib_SpecialActionWait",
	},
	Repeat = {
		valueKey = "Count",
		titleKey = "UI_PLib_SpecialActionRepeat",
	},
	PathFind = {
		valueKey = "Location",
		titleKey = "UI_PLib_SpecialActionPathFind",
	}
}

local function isPositiveInteger(value)
	return type(value) == "number"
		and value > 0
		and value < math.huge
		and value % 1 == 0
end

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

function PSpecialAction:isSupported()
	local definition = definitions[self.ActionSubType]
	if not definition or not self.ActionArgsSerialized then return false end
	return definition
		and isPositiveInteger(self.ActionArgsSerialized[definition.valueKey])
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
	if not self:isSupported() then
		self.deserializeError = "Invalid special action arguments"
		return nil
	end

	if self.ActionSubType == "Wait" then
		return PWaitAction:new(
			player,
			self.ActionArgsSerialized.Minutes
		)
	elseif self.ActionSubType == "PathFind" then
		return PISPathFindAction:new(
			player,
			self.ActionArgsSerialized.Location
		)
	end

	return nil
end

-- check
