PTimedActionArg["CraftRecipe"] = {
	serialize = function(self)
		local recipe = self.ActionObject.craftRecipe
		if recipe == nil then
			return PTimedActionF.NoneRetv
		end
		return {
			recipe = recipe:getName(),
			isHandCraft = recipe:getTags():contains("InHandCraft")
		}
	end,
	deserialize = function(self, player, serialized)
		local recipe = ScriptManager.instance:getCraftRecipe(serialized.recipe)
		if not recipe then
			self.deserializeError = "Cannot find craft recipe: " .. tostring(
				serialized.recipe
			)
		end
		return recipe
	end
}
