PTimedActionArg["RecipeItem"] = {
	serialize = function(self)
		if self.ActionObject.recipeItem == nil then
			return PTimedActionF.NoneRetv
		end
		return PTimedActionF.serializeItem(self.ActionObject.recipeItem)
	end,

	deserialize = function(self, player, serialized, i)
		local sItem = self.ActionArgsSerialized.RecipeItem
		local containers = self.Args[3]
		local foundItem = nil

		if containers then
			for cIdx = 0, containers:size() - 1 do
				foundItem = PTimedActionF.deserializeItem(
					containers:get(cIdx),
					serialized
				)
				if foundItem then break end
			end
		end

		if not foundItem then
			self.deserializeError = "Cannot find recipe item: " .. tostring(
				serialized.name or serialized.full_type
			)
			return nil
		end

		return foundItem
	end,
}
