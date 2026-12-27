function PTimedActionF.CanReachVehicleEnginePart(self, player)
	if PTimedActionF.CanInteractVehiclePart(player, self.Args[2]) then
		return true, getText("UI_PLib_ErrorTooFarFromVehicleEngine")
	end
	return false
end

function PTimedActionF.CanVehicleHoodBeOpen(self, player)
	local part = self.Args[2]
	local vehicle = part and part:getVehicle()
	local hood = vehicle and vehicle:getPartById("EngineDoor")
	local door = hood and hood:getDoor()
	if door and door:isOpen() then
		return false
	end
	return true, getText("UI_PLib_ErrorVehicleHoodClosed")
end
