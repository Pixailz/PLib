PTimedActionArg["CraftObject"] = {
	serialize = function(self)
		local serialized = PTimedActionF.serializeObjectInWorld(
			self.ActionObject.isoObject
		)
		return serialized
	end,
	deserialize = function(self, player, serialized)
		if self.ActionArgsSerialized.CraftRecipe.isHandCraft then
			return nil
		end
		local _, obj = PTimedActionF.deserializeObjectInWorld(
			serialized
		)
		if not obj then
			self.deserializeError = errorMessage
		else
			if obj.setUsingPlayer then
				obj:setUsingPlayer(player)
			end
		end
		return obj
	end,
}
