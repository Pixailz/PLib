PTimedActionArg["Fixed"] = {
    serialize = nil,
    deserialize = function(self, player, serialized, i, type, value)
		if type == "Int" then
			return tonumber(value)
		end
		return tostring(value)
    end,
}
