-- IsoWindow
function PTimedActionF.serializeIsoWindow(window)
	if window == nil then
		return PTimedActionF.NoneRetv
	end
	local square = window:getSquare()
	if square == nil then
		return PTimedActionF.NoneRetv
	end
	return {
		type = "IsoWindow",
		object = PTimedActionF.serializeObjectInWorld(window),
	}
end


function PTimedActionF.deserializeIsoWindow(self, serialized)
	local err, window = PTimedActionF.deserializeObjectInWorld(
		serialized.object
	)
	if err then
		self.deserializeError = err
	end
	return window
end

-- VehicleWindow
function PTimedActionF.serializeVehicleWindow(window)
	if window == nil then
		return PTimedActionF.NoneRetv
	end
	local part = window:getPart()
	if part == nil then
		return PTimedActionF.NoneRetv
	end
	return {
		type = "VehicleWindow",
		VehiclePart = PTimedActionF.serializeVehiclePart(part),
	}
end

function PTimedActionF.deserializeVehicleWindow(self, serialized)
	local err, part = PTimedActionF.deserializeVehiclePart(
		serialized.VehiclePart
	)
	if err then
		self.deserializeError = err
		return nil
	end
	local window = part:getWindow()
	if not window then
		self.deserializeError = "Cannot find VehicleWindow"
		return nil
	end
	return window
end
