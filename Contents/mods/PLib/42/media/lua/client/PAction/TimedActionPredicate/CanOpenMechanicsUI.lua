function PTimedActionF.CanOpenMechanicsUIHoodOpen(self, player)
	local hood = self.Args[3]
	local door = hood and hood:getDoor()
	if door and door:isOpen() then
		return false
	end
	return true, getText("UI_PLib_ErrorVehicleHoodClosed")
end
