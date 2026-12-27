function PTimedActionF.serializeVehiclePart(part)
	local inventoryItem = part:getInventoryItem()
	return {
		id = part:getId(),
		name = inventoryItem and inventoryItem:getDisplayName()
			or part:getId(),
		vehicle = PTimedActionF.serializeVehicle(part:getVehicle())
	}
end

function PTimedActionF.deserializeVehiclePart(part)
	local err, vehicle = PTimedActionF.deserializeVehicle(part.vehicle)
	if err then
		return err, nil
	end
	return PUtils.findVehiclePart(vehicle, part.id)
end
