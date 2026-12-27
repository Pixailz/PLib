function PTimedActionF.serializeItem(item)
	return {
		id = item:getID(),
		name = item:getDisplayName(),
		full_type = item:getFullType(),
	}
end

function PTimedActionF.deserializeItem(container, serializedItem, excludeIds)
	if container == PTimedActionF.NoneRetv then return nil end
	return PUtils.findItemInContainer(
		container,
		serializedItem.id,
		serializedItem.full_type,
		excludeIds
	)
end
