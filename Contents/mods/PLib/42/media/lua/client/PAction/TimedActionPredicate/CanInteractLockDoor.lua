function PTimedActionF.CanInteractLockDoor(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[2], PDefine.CanInteractMedium
	)
	then
		return true, getText("UI_PLib_ErrorDoorObjectTooFar")
	end
    return false
end
