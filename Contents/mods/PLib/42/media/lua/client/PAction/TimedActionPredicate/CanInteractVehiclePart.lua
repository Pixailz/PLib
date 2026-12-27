function PTimedActionF.CanInteractVehiclePart(player, part)
	local vehicle = part:getVehicle()
	if not vehicle then
		return true, getText("UI_PLib_ErrorCannotFindVehicle")
	end
	if not vehicle:isInArea(part:getArea(), player) then
		return true, getText("UI_PLib_ErrorCannotInteractWithVehiclePart")
	end
	return false
end
