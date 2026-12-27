PTimedActionArg["BuildItem"] = {
	serialize = function(self)
		local item = self.ActionObject.item
		if not item then return nil end
		local objName = item.objectInfo:getName()
		local entityScript = ScriptManager.instance:getGameEntityScript(objName)
		local displayName = entityScript and entityScript:getDisplayNameDebug()
		return {
			objectName = objName,
			name = displayName,
			nSprite = item.nSprite,
			north = item.north,
			south = item.south,
			east = item.east,
			west = item.west,
			bonusHealth = item.bonusHealth,
			x = item.square:getX(),
			y = item.square:getY(),
			z = item.square:getZ(),
		}
	end,

	deserialize = function(self, player, serialized, i)
		local objectInfo = SpriteConfigManager.GetObjectInfo(serialized.objectName)
		if not objectInfo then
			self.deserializeError = "Cannot find ObjectInfo"
			return nil
		end

		local buildObj = ISBuildIsoEntity:new(
			player,
			objectInfo,
			serialized.nSprite,
			ISInventoryPaneContextMenu.getContainers(player),
			nil
		)

		buildObj.player = player:getPlayerNum()
		buildObj.north = serialized.north
		buildObj.south = serialized.south
		buildObj.east = serialized.east
		buildObj.west = serialized.west
		buildObj.bonusHealth = serialized.bonusHealth
		buildObj.square = getCell():getGridSquare(
			serialized.x,
			serialized.y,
			serialized.z
		)

		if buildObj.buildPanelLogic and buildObj.craftRecipe then
			buildObj.buildPanelLogic:autoPopulateInputs()
			buildObj.buildPanelLogic:startCraftAction(nil)
		end

		return buildObj
	end,
}
