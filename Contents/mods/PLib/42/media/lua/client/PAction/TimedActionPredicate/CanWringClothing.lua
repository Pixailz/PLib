function PTimedActionF.CanWringClothing(self, player)
	local wringable = self.Args[2]
	if player:isEquippedClothing(wringable) then
		return true, getText("UI_PLib_ErrorUnwearToWring")
	end
	if player:isEquipped(wringable) then
		return true, getText("UI_PLib_ErrorUnequipToWring")
	end
	return false
end
