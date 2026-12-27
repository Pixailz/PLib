function PTimedActionF.CanFluidEmpty(self, player)
	local owner = self.ActionArgsSerialized.LiquidContainer.owner
	if owner.type == "Object" then
		return PTimedActionF.CanInteractWorldObject(
			player, self.Args[2]:getOwner(), PDefine.CanInteractMedium
		)
	end
	return false
end
