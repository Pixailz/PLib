function PTimedActionF.CanInteractVehiclePartDist(player, part, _dist)
	local vehicle = part:getVehicle()
	if not vehicle then
		return true, getText("UI_PLib_ErrorCannotFindVehicle")
	end
	local dist = vehicle:getAreaDist(part:getArea(), player)
	PLib.L:debug("Vehicle part distance from player " .. tostring(dist))
	if dist > _dist then
		return true, getText("UI_PLib_ErrorCannotInteractWithVehiclePart")
	end
	return false
end
