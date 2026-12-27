PTimedActionArg["RadioSecondaryItem"] = {
	serialize = function(self)
		local secondary = self.ActionObject.secondaryItem
		if secondary == nil then
			return PTimedActionF.NoneRetv
		elseif instanceof(secondary, "ComboItem") then
			return {
				type = "Item",
				value = PTimedActionF.serializeItem(secondary),
			}
		end
		return {
			type = "Field",
			value = secondary
		}
	end,
	deserialize = function(self, player, serialized)
		local item
		if serialized.type == "Item" then
			item = PTimedActionF.deserializeItem(
				player:getInventory(),
				serialized.value
			)
			if not item then
				self.deserializeError = errorMessage
			end
		elseif serialized.type == "Field" then
			return serialized.value
		end
		return item
	end,
}
