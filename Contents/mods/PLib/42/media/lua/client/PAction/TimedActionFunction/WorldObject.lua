function PTimedActionF.serializeObjectInWorld(object)
	if object == nil then return PTimedActionF.NoneRetv end
	local isWindow = instanceof(object, "IsoWindow")
	return {
		sprite = object:getSprite():getName(),
		name = ISMoveableSpriteProps.fromObject(object).name,
		x = object:getX(),
		y = object:getY(),
		z = object:getZ(),
		index = object:getObjectIndex(),
		isWindow = isWindow,
		north = object.getNorth and object:getNorth(),
	}
end

function PTimedActionF.deserializeObjectInWorld(serialized)
	local square = getCell():getGridSquare(
		serialized.x,
		serialized.y,
		serialized.z
	)

	if not square then
		return "Cannot find world object", nil
	end

	local objects = square:getObjects()

	for i = 0, objects:size() - 1 do
		local obj = objects:get(i)

		if obj:getObjectIndex() == serialized.index then
			if serialized.isWindow then
				if instanceof(obj, "IsoWindow")
					and obj:getNorth() == serialized.north then
					return nil, obj
				end
			else
				if PUtils.isSameRotatableSprite(
					obj:getSprite():getName(), serialized.sprite
				)
				then
					return nil, obj
				end
			end
		end
	end

	return "Cannot find world object", nil
end
