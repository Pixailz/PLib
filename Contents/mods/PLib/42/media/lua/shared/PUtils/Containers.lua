function PUtils.findContainer(x, y, z, i, type)
	local square = getCell():getGridSquare(x, y, z)
	if not square then
		return getText("UI_PLib_ErrorCannotFindSquare", x, y, z), nil
	end
	local obj = square:getObjects():get(i)
	if not obj then
		return getText("UI_PLib_ErrorCannotFindObjectIndex", i), nil
	end
	local container = obj:getContainerByType(type)
	if not container then
		return getText("UI_PLib_ErrorCannotFindContainerType", tostring(type), i), nil
	end
	return nil, container
end

function PUtils.findBackpack(player, id)
	local bagItem = player:getInventory():getItemWithID(id)
	if not bagItem then
		local floor = ISInventoryPage.GetFloorContainer(player:getPlayerNum())
		if floor then
			bagItem = floor:getItemWithID(id)
		end
	end
	if not bagItem then
		return getText("UI_PLib_ErrorCannotFindBagId", id), nil
	end
	return nil, bagItem:getItemContainer()
end


function PUtils.findCorpse(x, y, z, objectID)
	local square = getCell():getGridSquare(x, y, z)
	if not square then
		return getText("UI_PLib_ErrorCannotFindSquare", x, y, z), nil
	end
	local bodies = square:getDeadBodys()
	if not bodies or bodies:isEmpty() then
		return getText("UI_PLib_ErrorNoCorpseFound", x, y, z), nil
	end
	if objectID then
		for i = 0, bodies:size() - 1 do
			local body = bodies:get(i)
			if body:getObjectIDAsLong() == objectID then
				return nil, body
			end
		end
	end
	return getText("UI_PLib_ErrorCannotFindTargetCorpse", x, y, z), nil
end

function PUtils.findVehicle(vehicleSqlId, x, y, z)
	local vehicles = getCell():getVehicles()
	if vehicles and vehicleSqlId then
		local it = vehicles:iterator()
		while it:hasNext() do
			local v = it:next()
			if v:getSqlId() == vehicleSqlId then
				return nil, v
			end
		end
	end
	if x and y then
		local sq = getCell():getGridSquare(math.floor(x), math.floor(y), z or 0)
		local v = sq and sq:getVehicleContainer()
		if v then return nil, v end
	end
	return getText("UI_PLib_ErrorCannotFindTargetVehicle"), nil
end

function PUtils.findVehiclePart(vehicle, partId)
	local part = vehicle:getPartById(partId)
	if not part then
		return getText("UI_PLib_ErrorCannotFindVehiclePart", tostring(partId)), nil
	end
	return nil, part
end
