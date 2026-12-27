function PTimedActionF.CanOpenVehicleDoor(self, player)
	if self.Args[3]:getDoor():isLocked() then
		return true, getText("UI_PLib_ErrorCannotOpenVehicleDoor")
	end
	return false
end
