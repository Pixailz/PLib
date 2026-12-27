function PTimedActionF.CanClean(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[2], PDefine.CanInteractMedium
	)
	then
		return true, getText("UI_PLib_ErrorCannotInteractCleanLocation")
	end
	if not player:isEquipped(self.Args[3]) then
		return true, getText("UI_PLib_Error")
	end
	return false
end
