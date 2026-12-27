function PTimedActionF.CanInteractWorldObject(player, obj, _dist)
	local dist = IsoUtils.DistanceTo(
		player:getX(), player:getY(), obj:getX(), obj:getY()
	)
	PLib.L:debug("World object distance from player " .. tostring(dist))
	if dist > _dist then
		return true, getText("UI_PLib_ErrorCannotInteractWithObject")
	end
	return false
end
