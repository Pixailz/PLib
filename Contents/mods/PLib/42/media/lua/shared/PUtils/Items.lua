function PUtils.findItemInContainer(container, targetID, targetFullType, excludeIds)
	local have_exclusion = (excludeIds ~= nil)
	if not container then return nil end

	if targetID then
		-- local item = container:getItemWithIDRecursiv(targetID)
		local item = container:getItemWithID(targetID)
		if item then
			local item_id = item:getID()
			-- if have_exclusion and not excludeIds[item_id] then
			-- 	excludeIds[item_id] = true
			-- 	return item
			-- end
			if have_exclusion then
				if not excludeIds[item_id] then
					excludeIds[item_id] = true
					return item
				end
			else
				return item
			end
		end
	end

	if not targetFullType then return nil end

	local function findType(fullType)
		-- local items = container:getAllTypeRecurse(fullType)
		local items = container:getAllType(fullType)

		for i = 0, items:size() - 1 do
			local item = items:get(i)
			local item_id = item:getID()
			if have_exclusion then
				if not excludeIds[item_id] then
					excludeIds[item_id] = true
					return item
				end
			else
				return item
			end
		end
	end

	local item = findType(targetFullType)
	if item then
		return item
	end

	local module, sprite = targetFullType:match("^([^%.]+)%.(.+)$")
	if not sprite then
		return nil
	end

	local props = ISMoveableSpriteProps.new(sprite)
	if not props then
		return nil
	end

	for _, face in pairs(props:getFaces() or {}) do
		item = findType(face:find("%.") and face or module .. "." .. face)
		if item then
			return item
		end
	end

	return nil
end

function PUtils.isContainerInRange(player, container)
	if container == player:getInventory() then return true end
	local lootPage = getPlayerLoot(player:getPlayerNum())
	if lootPage and lootPage.backpacks then
		for _, button in ipairs(lootPage.backpacks) do
			if button.inventory == container then
				return true
			end
		end
	end
	return false
end

function PUtils.isItemGunMagazine(item)
	return not instanceof(item, "HandWeapon")
		and item.getAmmoType and item:getAmmoType() ~= nil
		and item.getMaxAmmo and item:getMaxAmmo() > 0
end

function PUtils.isItemGun(item)
	if not instanceof(item, "HandWeapon") then
		return false
	end
	return item:getAmmoType() ~= nil
		and item:getMagazineType() == nil
		and item:getMaxAmmo() > 0
end

function PUtils.isItemWearable(item)
	if (instanceof(item, "InventoryContainer")
		or item:hasTag(ItemTag.WEARABLE)
	) and item:canBeEquipped() ~= "" then
		return true
	end
	if (
		item:getCategory() == "Clothing"
		or item:getCategory() == "AlarmClock"
	) and item:getBodyLocation() ~= "" then
		return true
	end
	return false
end

function PUtils.isItemWashable(item)
	if item:hasTag(ItemTag.CAN_BE_WASHED) then
		return true
	end
	return false
end

function PUtils.isEquipable(item)
	return item:getBodyLocation() == nil
		or item:getBodyLocation() == ""
		or instanceof(item, "InventoryContainer")
end

function PUtils.isMovable(item)
	if instanceof(item, "Moveable") then
		local props = ISMoveableSpriteProps.new(item:getWorldSprite())
		return props and props.isMoveable
	end
	return false
end

function PUtils.isItem(item, type)
	if type == "GunMagazine" then
		return PUtils.isItemGunMagazine(item)
	elseif type == "Gun" then
		return PUtils.isItemGun(item)
	elseif type == "Wearable" then
		return PUtils.isItemWearable(item)
	elseif type == "Equipable" then
		return PUtils.isEquipable(item)
	elseif type == "Movable" then
		return PUtils.isMovable(item)
	elseif type == "Washable" then
		return PUtils.isItemWashable(item)
	end
	return item ~= nil
end
