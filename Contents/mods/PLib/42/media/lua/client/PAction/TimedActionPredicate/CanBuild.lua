function PTimedActionF.CanBuild(self, player)
	local distance = IsoUtils.DistanceTo(
		player:getX(),
		player:getY(),
		self.ActionArgsSerialized.BuildX,
		self.ActionArgsSerialized.BuildY
	)

	PLib.L:debug(string.format(
		"Build distance from player %.2f ( > %.2f)",
		distance, PDefine.CanInteractMedium
	))
	if distance > PDefine.CanInteractMedium then
		return true, getText("UI_PLib_ErrorBuildLocationTooFar")
	end
	return false
end
