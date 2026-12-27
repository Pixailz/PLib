function PTimedActionF.CanTakeFuel(self, player)
	local square = self.Args[2]:getSquare()
	if player:getZ() ~= square:getZ() then
		return true, getText("UI_PLib_ErrorNotOnTheSameLevel")
	end
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		square:getX() + 0.5,
		square:getY() + 0.5
	)
	if dist > 1.6 then
		return true, getText("UI_PLib_ErrorTooFarFromFuelStation")
	end
    return false
end
