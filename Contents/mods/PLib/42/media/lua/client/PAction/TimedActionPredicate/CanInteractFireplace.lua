function PTimedActionF.CanInteractFireplace(self, player)
	local dist = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.BBQ.x,
		self.ActionArgsSerialized.BBQ.y
	)
	PLib.L:debug("BBQ object distance from player " .. tostring(dist))
	if dist > PDefine.CanInteractLong then
		return true, getText("UI_PLib_ErrorFireplaceObjectTooFar")
	end
	return false
end
