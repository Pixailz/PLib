function PTimedActionF.CanInstallVehiclePart(self, player)
	local status, err = PTimedActionF.CanInteractVehiclePart(
		player, self.Args[2]
	)
	if status then
		return true, err
	end
	return false
end
