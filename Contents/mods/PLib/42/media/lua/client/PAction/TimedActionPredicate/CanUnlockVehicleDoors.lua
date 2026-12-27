function PTimedActionF.CanUnlockVehicleDoorHasKey(self, player)
	if PTimedActionF.HaveKey(self.Args[2]:getVehicle(), player) then
		return false
	end
	return true, getText("UI_PLib_ErrorVehicleKeyNotFound")
end

function PTimedActionF.CanUnlockVehicleDoorBeReached(self, player)
	if PTimedActionF.CanInteractVehiclePart(player, self.Args[2]) then
		return true, getText("UI_PLib_ErrorTooFarFromVehicleDoor")
	end
	return false
end
