local function CanTransferAction(containerType, container, player)
	if containerType ~= "backpack"
	and not PUtils.isContainerInRange(player, container) then
		return false
	end
	return true
end

function PTimedActionF.CanTransferSourceContainer(self, player)
	if not CanTransferAction(
		self.ActionArgsSerialized.SourceContainer.containerType,
		self.Args[3], player
	)
	then
		return true, getText("UI_PLib_ErrorSourceContainerOutOfRange")
	end
	return false
end

function PTimedActionF.CanTransferDestinationContainer(self, player)
	if not CanTransferAction(
		self.ActionArgsSerialized.DestContainer.containerType,
		self.Args[4], player
	)
	then
		return true, getText("UI_PLib_ErrorDestinationContainerOutOfRange")
	end
	return false
end
