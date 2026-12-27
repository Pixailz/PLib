function PUtils.getDisplayNameFromSprite(spriteName)
	local moveProps = ISMoveableSpriteProps.new(spriteName)
	if moveProps and moveProps.name then
		return Translator.getMoveableDisplayName(moveProps.name)
	end
	return spriteName
end

function PUtils.isSameRotatableSprite(target, original)
	if not target or not original then return false end
	if target == original then return true end

	local origProps = ISMoveableSpriteProps.new(original)
	if origProps then
		local faces = origProps:getFaces()
		if faces then
			for _, faceSpriteName in pairs(faces) do
				if faceSpriteName == target then
					return true
				end
			end
		end
	end

	return false
end
