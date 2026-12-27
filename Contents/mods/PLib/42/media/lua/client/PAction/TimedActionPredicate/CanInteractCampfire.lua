function PTimedActionF.CanInteractCampfire(self, player)
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.Campfire.x,
		self.ActionArgsSerialized.Campfire.y
	)
	PLib.L:debug("Campfire object distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractLong then
		return true, getText("UI_PLib_ErrorFireplaceObjectTooFar")
	end
	return false
end
