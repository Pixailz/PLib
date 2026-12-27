function PTimedActionF.CanHornPlayerInVehicle(self, player)
	if not player:getVehicle() then
		return true, getText("UI_PLib_ErrorPlayerNotInVehicle")
	end
	return false
end

function PTimedActionF.CanHornPlayerIsDriver(self, player)
	local vehicle = player:getVehicle()
	if not vehicle or not vehicle:isDriver(player) then
		return true, getText("UI_PLib_ErrorNotDriver")
	end
	return false
end
