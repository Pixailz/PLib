function PTimedActionF.CanInteractGenerator(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[2], PDefine.CanInteractMedium
	)
	then
		return true, getText("UI_PLib_ErrorCannotInteractGenerator")
	end
	return false
end
