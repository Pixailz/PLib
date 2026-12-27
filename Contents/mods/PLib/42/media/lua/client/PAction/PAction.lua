PAction = PAction or ISBaseObject:derive("PAction")

function PAction:new(actionObject)
    local o = {}
    setmetatable(o, self)
    o.ActionObject = actionObject
    if not o.ActionObject then
        return o
    end

    if not ISBaseTimedAction:instanceof(o.ActionObject)
    or not o:initialize(o.ActionObject.Type)
    then
        PLib.L:debug(string.format("UnknownType: %s\n%s",
            o.ActionObject.Type, tostring(o.ActionObject)
        ))
        return o
    end

    o:serializeArg()
    return o
end

function PAction:initialize(subType)
    self.ActionType = "TimedAction"

    local definition = PTimedActionId[subType]
    if not definition then return false end

    self.ActionSubType = subType
    self.ActionName = definition.Name
    self.ActionNewArg = definition.NewArg or {}
    self.ActionBatch = definition.Batch
    return true
end

function PAction:getType()
	if ISBaseTimedAction:instanceof(self.ActionObject) then
		self.ActionType = "TimedAction"
	end
end

function PAction:getSubType()
	local subType = self.ActionObject.Type
	local map = PTimedActionId[subType]
	if not map then return end

	self.ActionSubType = subType
	self.ActionName = map.Name
	self.ActionNewArg = map.NewArg or {}
	self.ActionBatch = map.Batch
end

function PAction:serializeArg()
	self.ActionArgsSerialized = {}
	PLib.L:debug("Serializing " .. tostring(self.ActionObject))
	for i, v in ipairs(self.ActionNewArg) do
		if #PUtils.string_split(v, ":") == 1 then
			local serialize_func = PTimedActionArg[v].serialize
			if serialize_func then
				self.ActionArgsSerialized[v] = serialize_func(
					self, getPlayer()
				)
				if self.ActionArgsSerialized[v] == nil then
					PLib.L:warn("Something went wrong serializing " .. v)
				else
					PLib.L:debug(string.format("serialized: %s -> %s",
						v, tostring(self.ActionArgsSerialized[v]))
					)
				end
			end
		end
	end
end

function PAction:isSupported()
	return self.ActionSubType
end

function PAction:deserializeArg(player)
	self.deserializeError = nil
	for i, v in ipairs(self.ActionNewArg) do
		local arg
		if self.ActionArgsSerialized[v] == PTimedActionF.NoneRetv then
			arg = nil
		else
			local splitted_key = PUtils.string_split(v, ":")
			local deserialize_args = {
				self,
				player,
				self.ActionArgsSerialized[v],
				i
			}
			local deserialize_key
			if #splitted_key > 1 then
				deserialize_key = splitted_key[1]
				for ii = 2, #splitted_key do
					table.insert(deserialize_args, splitted_key[ii])
				end
			else
				deserialize_key = v
			end
			local deserialize_func = PTimedActionArg[deserialize_key].deserialize
			if deserialize_func then
				arg = deserialize_func(unpack(deserialize_args))
				if arg == nil then
					return
				end
			end
		end

		PLib.L:debug(string.format("deserialized: %s -> %s",
			v, tostring(arg))
		)
		self.Args[i] = arg
	end
end

function PAction:postDeserializeArg(player)
	for i, v in ipairs(self.ActionNewArg) do
		if #PUtils.string_split(v, ":") > 1 then return end
		if self.ActionArgsSerialized[v] ~= PTimedActionF.NoneRetv then
			local post_deserialize_func = PTimedActionArg[v].post_deserialize
			if post_deserialize_func then
				local arg
				arg = post_deserialize_func(self, player, self.ActionArgsSerialized[v], i)
				if arg == nil then
					return
				end
				PLib.L:debug(string.format("post_deserialized: %s -> %s",
					v, tostring(arg))
				)
				self.Args[i] = arg
			end
		end
	end
end

function PAction:renew(player)
	if not self:isSupported() then return nil end
	self.Args = {}
	self:deserializeArg(player)
	if self.deserializeError then
		local message = getText(
			"UI_PLib_ErrorCouldntRebuildAction", self.deserializeError
		)
		PLib.L:warn(message)
		PLib.N:bad(message)
		return nil
	end
	self:postDeserializeArg(player)
	if self.deserializeError then
		local message = getText(
			"UI_PLib_ErrorCouldntPostRebuildAction", self.deserializeError
		)
		PLib.L:warn(message)
		PLib.N:bad(message)
		return nil
	end
	local map = PTimedActionId[self.ActionSubType]
	if not map then return nil end
	if map.CanExecute then
		for _, predicate in ipairs(map.CanExecute) do
			-- local predicate_name = PUtils.findClosureName(predicate)
			local isSatisfied, err = predicate(self, player)
			if isSatisfied then
				-- PLib.L:debug(string.format(
				-- 	"%s -> Bad -> %s", predicate_name, err
				-- ))
				PLib.N:bad(err)
				return nil
			-- else
			-- 	PLib.L:debug(string.format(
			-- 		"%s -> Good", predicate_name
			-- 	))
			end
		end
	end

	for i = 1, #self.ActionNewArg do
		PLib.L:debug(string.format("[%d] = %s", i, tostring(self.Args[i])))
	end

	local new_action = map.BaseObject:new(unpack(
		self.Args, 1, #self.ActionNewArg
	))
	new_action.isPAction = true
	return new_action
end

function PAction:getSerialized()
    return {
        Kind = self.Kind,
        ActionSubType = self.ActionSubType,
        ActionArgsSerialized = self.ActionArgsSerialized,
    }
end

function PAction.newFromSerialized(serialized)
    local action = PAction:new(nil)
    action.Kind = serialized.Kind
    action:initialize(serialized.ActionSubType)
    action.ActionArgsSerialized = serialized.ActionArgsSerialized
    return action
end
