PActionBatch = PActionBatch or ISBaseObject:derive("PActionBatch")

function PActionBatch:new(action)
	local o = {}
	setmetatable(o, self)

	o.Kind = "Batched"
	o.First = action
	o.CommonArgs = {}
	o.PerItemArgs = {}

	if not o.First then
		return o
	end

	local varyingArgs = {}

	for _, name in ipairs(o.First.ActionBatch) do
		varyingArgs[name] = true
	end

	for name, value in pairs(o.First.ActionArgsSerialized) do
		if not varyingArgs[name] then
			o.CommonArgs[name] = value
		else
			o.PerItemArgs[name] = {
				name = value.name,
				full_type = value.full_type,
				ids = { value.id },
			}
		end
	end

	return o
end

function PActionBatch:isSupported()
	return self.First.ActionBatch ~= nil
end

function PActionBatch:getSerialized()
	return {
		Kind = self.Kind,
		First = self.First:getSerialized(),
		CommonArgs = self.CommonArgs,
		PerItemArgs = self.PerItemArgs,
	}
end

function PActionBatch.newFromSerialized(serialized)
	local batch = PActionBatch:new(nil)

	batch.Kind = serialized.Kind
	batch.First = PAction.newFromSerialized(serialized.First)
	batch.CommonArgs = serialized.CommonArgs
	batch.PerItemArgs = serialized.PerItemArgs

	return batch
end

function PActionBatch._canBatchAction(a, b)
	if not a.ActionBatch or not b.ActionBatch then
		return false
	end

	return a.ActionObject:canMergeAction(b.ActionObject)
		and a.ActionObject.item:getFullType()
		== b.ActionObject.item:getFullType()
end

function PActionBatch:canAddAction(candidate)
	return PActionBatch._canBatchAction(self.First, candidate)
end

function PActionBatch.canBatchAction(lastAction, candidate)
	return PActionBatch._canBatchAction(lastAction, candidate)
end

function PActionBatch:addAction(action)
	for _, name in ipairs(self.First.ActionBatch) do
		local data = self.PerItemArgs[name]
		local value = action.ActionArgsSerialized[name]

		data.ids[#data.ids + 1] = value.id
	end
end

function PActionBatch:renew(player)
	local itemArg = self.First.ActionBatch[1]
	local itemValues = self.PerItemArgs[itemArg]
	local sharedArgs = {
		ActionArgsSerialized = self.CommonArgs,
	}

	local sourceContainer = PTimedActionArg.SourceContainer.deserialize(
		sharedArgs,
		player,
		sharedArgs.ActionArgsSerialized.SourceContainer
	)

	if not sourceContainer then
		return nil
	end

	sharedArgs.deserializeError = nil

	local destContainer = PTimedActionArg.DestContainer.deserialize(
		sharedArgs,
		player,
		sharedArgs.ActionArgsSerialized.DestContainer
	)

	if not destContainer then
		return nil
	end

	local definition = PTimedActionId[self.First.ActionSubType]
	local actions = {}
	local itemData = {
		name = itemValues.name,
		full_type = itemValues.full_type,
	}
	local excludeIds = {}
	for i, id in ipairs(itemValues.ids) do
		itemData.id = id
		local instance = PTimedActionF.deserializeItem(
			sourceContainer,
			itemData,
			excludeIds
		)
		if not instance then
			return actions
		end

		local action = definition.BaseObject:new(
			player,
			instance,
			sourceContainer,
			destContainer
		)
		action.isPAction = true
		actions[i] = action
	end

	return actions
end
