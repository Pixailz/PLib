function PTimedActionF.CanInteractVehicle(player, vehicle)
	local dist = vehicle:DistTo(player)
	PLib.L:debug("Vehicle distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractLong then
		return true, getText("UI_PLib_ErrorCannotInteractWithVehicle")
	end
	return false
end
