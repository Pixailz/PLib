function PTimedActionF.serializeLocation(location)
	return {
		x = location:getX(),
		y = location:getY(),
		z = location:getZ(),
	}
end

function PTimedActionF.deserializeLocation(location)
	return getCell():getGridSquare(
		location.x,
		location.y,
		location.z
	)
end
