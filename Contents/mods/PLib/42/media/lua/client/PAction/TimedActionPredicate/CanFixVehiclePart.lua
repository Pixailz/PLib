function PTimedActionF.CanFixVehiclePart(self, player)
	if PTimedActionF.CanInteractVehiclePart(player, self.Args[2]) then
		return true, getText("UI_PLib_ErrorTooFarFromVehiclePart")
	end
	return false
end
