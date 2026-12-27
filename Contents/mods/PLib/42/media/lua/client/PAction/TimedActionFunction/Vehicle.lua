function PTimedActionF.serializeVehicle(vehicle)
	local square = vehicle:getSquare()
	local name = vehicle:getScript():getName()

	return {
		id = vehicle:getSqlId(),
		name = getTextOrNull("IGUI_VehicleName" .. name) or name,
		x = square:getX(), y = square:getY(), z = square:getZ(),
	}
end

function PTimedActionF.deserializeVehicle(svehicle)
	return PUtils.findVehicle(
		svehicle.id, svehicle.x, svehicle.y, svehicle.z
	)
end
