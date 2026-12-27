PTimedActionArg["RadioDevice"] = {
	serialize = function(self)
		local device = self.ActionObject.device
		if device == nil then
			return PTimedActionF.NoneRetv
		elseif instanceof(device, "Radio") then
			return {
				type = "Item",
				value = PTimedActionF.serializeItem(device),
			}
		elseif instanceof(device, "IsoObject") then
			return {
				type = "Object",
				value = PTimedActionF.serializeObjectInWorld(device),
			}
		elseif instanceof(device, "VehiclePart") then
			return {
				type = "VehiclePart",
				value = PTimedActionF.serializeVehiclePart(device),
			}
		end
		return nil
	end,
	deserialize = function(self, player, serialized)
		local err, device
		if serialized.type == "Item" then
			device = PTimedActionF.deserializeItem(
				player:getInventory(),
				serialized.value
			)
			if not device then
				err = "Cannot found radio item"
			end
		elseif serialized.type == "Object" then
			err, device = PTimedActionF.deserializeObjectInWorld(
				serialized.value
			)
		elseif serialized.type == "VehiclePart" then
			err, device = PTimedActionF.deserializeVehiclePart(
				serialized.value
			)
		end
		if err then
			self.deserializeError = err
		end
		return device
	end

}
