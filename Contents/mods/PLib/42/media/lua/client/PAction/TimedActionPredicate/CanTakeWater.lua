function PTimedActionF.CanTakeWater(self, player)
	if PTimedActionF.CanInteractWorldObject(
		player, self.Args[3], PDefine.CanInteractMedium
	) then
		return true, getText("UI_PLib_ErrorWaterSourceTooFar")
	end
    return false
end
