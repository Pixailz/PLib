function PTimedActionF.CanLockVehicleDoors(self, player)
    if not self.Args[2]:isDriver(player) then
        return true, getText("UI_PLib_ErrorNotDriver")
    end
    return false
end
