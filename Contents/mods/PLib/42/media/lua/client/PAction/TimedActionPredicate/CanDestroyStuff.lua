function PTimedActionF.CanDestroyStuff(self, player)
	local primary = player:getPrimaryHandItem()
	local secondary = player:getSecondaryHandItem()

	local hasSledge = (primary and primary:hasTag(ItemTag.SLEDGEHAMMER))
		or (secondary and secondary:hasTag(ItemTag.SLEDGEHAMMER))

	if not hasSledge then
		return true, getText("UI_PLib_ErrorNeedSledgehammer")
	end

	return false
end
