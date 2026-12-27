function PTimedActionF.HaveKey(vehicle, player)
    local keyId = vehicle:getKeyId()
    local hasKey = keyId ~= -1
        and player:getInventory():haveThisKeyId(keyId) ~= nil
		or vehicle:isKeysInIgnition()
	return hasKey
end
