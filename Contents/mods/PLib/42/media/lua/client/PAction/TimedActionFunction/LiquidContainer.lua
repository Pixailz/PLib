function PTimedActionF.serializeLiquidContainer(owner)
	if instanceof(owner, "InventoryItem") then
		return {
			type = "Item",
			value = PTimedActionF.serializeItem(owner),
		}
	elseif instanceof(owner, "IsoObject") then
		return {
			type = "Object",
			value = PTimedActionF.serializeObjectInWorld(owner),
		}
	end
end

function PTimedActionF.deserializeLiquidContainer(player, serialized)
	if serialized.type == "Item" then
		local owner = PTimedActionF.deserializeItem(
			player:getInventory(),
			serialized.value
		)
		if owner == nil then
			return "Cannot find liquid container item", nil
		end
		return nil, owner
	elseif serialized.type == "Object" then
		local err, owner = PTimedActionF.deserializeObjectInWorld(
			serialized.value
		)
		if err then
			return "Cannot find liquid container object", nil
		end
		return nil, owner
	end

	return "Unsupported liquid container owner", nil
end
