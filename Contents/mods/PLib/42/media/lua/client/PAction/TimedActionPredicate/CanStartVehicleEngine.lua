function PTimedActionF.CanStartEnginePlayerInVehicle(self, player)
	if not player:getVehicle() then
		return true, getText("UI_PLib_ErrorNotInTargetVehicle")
	end
	return false
end

function PTimedActionF.CanStartEnginePlayerIsDriver(self, player)
	local vehicle = player:getVehicle()
	if not vehicle or not vehicle:isDriver(player) then
		return true, getText("UI_PLib_ErrorNotDriver")
	end
	return false
end

function PTimedActionF.CanStartEngineHasKey(self, player)
	local vehicle = player:getVehicle()
	if vehicle and PTimedActionF.HaveKey(vehicle, player) then
		return false
	end
	return true, getText("UI_PLib_ErrorVehicleKeyNotFound")
end
