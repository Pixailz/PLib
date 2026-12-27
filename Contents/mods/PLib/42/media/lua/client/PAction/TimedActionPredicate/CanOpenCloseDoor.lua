function PTimedActionF.CanOpenCloseDoor(self, player)
	local square = self.Args[2]:getSquare()
	if not square then
		return true, getText("UI_PLib_ErrorCouldNotGetSquare")
	end
	if PTimedActionF.CanInteractWorldObject(player, square, PDefine.CanInteractMedium)
	then
		return true, getText("UI_PLib_ErrorCannotOpenDoor")
	end
	return false
end
