function PTimedActionF.CanInteractLight(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[3], PDefine.CanInteractMedium
	)
	then
		return true, getText("UI_PLib_ErrorLightObjectTooFar")
	end
    return false
end
