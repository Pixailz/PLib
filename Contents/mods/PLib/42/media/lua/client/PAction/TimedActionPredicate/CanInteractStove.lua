function PTimedActionF.CanInteractStove(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[2], PDefine.CanInteractMedium
	)
	then
		return true, getText("UI_PLib_ErrorStoveObjectTooFar")
	end
    return false
end
