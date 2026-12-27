function PTimedActionF.serializeContainer(container)
	local containerType = container:getType()
	local parent = container:getParent()
	local serialized = {
		type = containerType,
	}
	if containerType == "floor" then
		serialized.containerType = "floor"
	elseif not parent then
		serialized.containerType = "backpack"
		serialized.id = container:getContainingItem():getID()
	elseif instanceof(parent, "IsoPlayer") then
		serialized.containerType = "player"
	elseif instanceof(parent, "BaseVehicle") then
		serialized.containerType = "vehicle"
		serialized.vehiclePart = PTimedActionF.serializeVehiclePart(
			container:getVehiclePart()
		)
	elseif instanceof(parent, "IsoDeadBody") then
		serialized.containerType = "corpse"
		serialized.corpse = PTimedActionF.serializeCorpse(parent)
	else
		local square = parent:getSquare()
		serialized.containerType = "container"
		serialized.container = PTimedActionF.serializeObjectInWorld(
			parent
		)
	end

	return serialized
end

function PTimedActionF.deserializeContainer(self, player, serialized)
	local err, container

	if serialized.containerType == "player" then
		return player:getInventory()
	elseif serialized.containerType == "floor" then
		local loot = getPlayerLoot(player:getPlayerNum())
		if not loot then
			self.deserializeError = "Cannot refresh floor container"
			return nil
		end

		loot:refreshBackpacks()
		return ISInventoryPage.GetFloorContainer(player:getPlayerNum())
	elseif serialized.containerType == "container" then
		err, container = PTimedActionF.deserializeObjectInWorld(
			serialized.container
		)
		if not err then
			container = container:getItemContainer()
		end

	elseif serialized.containerType == "backpack" then
		err, container = PUtils.findBackpack(player, serialized.id)
	elseif serialized.containerType == "vehicle" then
		err, container = PTimedActionF.deserializeVehiclePart(
			serialized.vehiclePart
		)
		if not err then
			container = container:getItemContainer()
		end
	elseif serialized.containerType == "corpse" then
		err, container = PTimedActionF.deserializeCorpse(
			player, serialized.corpse
		)
		if not err then
			container = container:getContainer()
		end
	else
		err = "Container type " .. serialized.type .. " not implemented"
	end

	if err then
		self.deserializeError = err
		return nil
	end

	return container
end
