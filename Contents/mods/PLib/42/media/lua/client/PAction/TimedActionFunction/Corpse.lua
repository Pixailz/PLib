function PTimedActionF.serializeCorpse(corpse)
	local square = corpse:getSquare()
	local mod_data = corpse:getModData()
	if not mod_data.PixLib_UUID then
		mod_data.PixLib_UUID = getRandomUUID()
		if isClient() then
			corpse:transmitModData()
		end
	end
	return {
		uuid = mod_data.PixLib_UUID,
		x = square:getX(),
		y = square:getY(),
		z = square:getZ(),
	}
end

local function deserializeCorpse(square, corpse)
	local bodies = square:getDeadBodys()
	if not bodies or bodies:isEmpty() then
		return "No corpse found at square", nil
	end
	for i = 0, bodies:size() - 1 do
		local body = bodies:get(i)
		if body:hasModData()
			and body:getModData().PixLib_UUID == corpse.uuid then
			return nil, body
		end
	end
	return "Cannot find target corpse", nil
end

function PTimedActionF.deserializeCorpse(player, corpse)
	local square = player:getSquare()
	if not square then
		return "Cannot find square at player", nil
	end
	local err, body = deserializeCorpse(square, corpse)
	if not err then
		return nil, body
	end
	square = getCell():getGridSquare(corpse.x, corpse.y, corpse.z)
	if not square then
		return string.format("Cannot find square at %i,%i,%i",
			corpse.x, corpse.y, corpse.z
		), nil
	end
	local err, body = deserializeCorpse(square, corpse)
	if not err then
		return nil, body
	end
	return err, nil
end
