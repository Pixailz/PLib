PTimedActionArg["CraftBench"] = {
	serialize = function(self)
		if self.ActionObject.craftBench == nil then
			return PTimedActionF.NoneRetv
		end
		return true
	end,

	deserialize = function(self, player, serialized, i)
		local bench = self.Args[i - 1]:getComponent(ComponentType.CraftBench)
		if not bench then
			self.deserializeError = "Object does not have a CraftBench component"
			return nil
		end
		return bench
	end,
}
