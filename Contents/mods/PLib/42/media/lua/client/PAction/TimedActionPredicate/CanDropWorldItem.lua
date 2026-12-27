function PTimedActionF.CanDropWorldItem(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[3], PDefine.CanInteractMedium
	) then
		return true, getText("UI_PLib_ErrorCannotDropItem")
	end
end
