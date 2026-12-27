PTimedActionArg["CraftContainers"] = {
	serialize = nil,
	deserialize = function(self, player, serialized)
		local resultList = ISInventoryPaneContextMenu.getContainers(player)

		if not resultList or resultList:isEmpty() then
			self.deserializeError = "Cannot retrieve craft containers"
		end

		return resultList
	end,
}
