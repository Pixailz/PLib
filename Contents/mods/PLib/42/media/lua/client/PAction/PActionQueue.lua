PActionQueue = PActionQueue or ISBaseObject:derive("PActionQueue")

function PActionQueue:new(player, action_ui_list, macro_loader)
	local o = {}
	setmetatable(o, self)
	o.player = player
	o.actions = {}
	o.current_index = 0

	o.running_setting = nil
	o.action_ui_list = action_ui_list
	o.macro_loader = macro_loader

	return o
end

function PActionQueue:add(action)
	table.insert(self.actions, action)
end

function PActionQueue:stop()
	self.current_index = 0
	self.pendingRepeat = nil
	self.running_macro = nil
	self.running_setting = nil
	-- clear potential batched action
	ISTimedActionQueue.clear(self.player)
	if self.batch == nil then return end
	for _, action in ipairs(self.batch) do
		action:forceStop()
	end
end

function PActionQueue:clear()
	self.actions = {}
	self.current_index = 0
	self.batch = nil
	self.pendingRepeat = nil
	PActionQueue.CurrentActionOriginalStop = nil
end

function PActionQueue:finish()
	if self.running_setting and self.running_setting.mode == "Loop" then
		self:start()
	elseif self.running_setting and self.running_setting.mode == "Macro" then
		self.action_ui_list:clear()
		self:clear()
		if not self:addMacro(self.running_setting.modeArg) then
			return
		end
		if #self.actions == 0 then
			return
		end
		self:start()
	else
		self:stop()
	end
end

function PActionQueue:addMacro(macro_id)
	if type(self.macro_loader) ~= "function" then
		PLib.L:error("Cannot load macro: no macro loader is configured")
		self:stop()
		return false
	end

	local macro = self.macro_loader(macro_id)
	if not macro then
		self:stop()
		return false
	end

	self.running_macro = macro_id
	self.running_setting = macro.setting

	for _, serialized in ipairs(macro.actions) do
		local action = PActionQueue.deserializeAction(serialized)
		if action then
			PActionDisplay.addToList(self.action_ui_list, action)
			self:add(action)
		else
			PLib.L:warn("Skipping invalid serialized special action")
		end
	end

	return true
end

function PActionQueue:start()
	if #self.actions == 0 then
		PLib.L:warn("Cannot start a macro with no actions")
		PLib.N:warn(getText("UI_PLib_EmptyMacro"))
		self:stop()
		return
	end

	self.current_index = 1
	self.pendingRepeat = nil
	self:next()
end

function PActionQueue:queueAction(action)
	self.running_macro = nil
	self.running_setting = nil
	self:clear()
	self:add(action)
	self:start()
end

function PActionQueue:canReorder(fromIndex, targetIndex)
	return true
end

function PActionQueue:reorder(fromIndex, targetIndex)
	local activeIndex = self.current_index - 1
	local action = table.remove(self.actions, fromIndex)
	if action then
		table.insert(self.actions, targetIndex, action)
		if activeIndex > 0 then
			if fromIndex == activeIndex then
				activeIndex = targetIndex
			elseif fromIndex < activeIndex and targetIndex >= activeIndex then
				activeIndex = activeIndex - 1
			elseif fromIndex > activeIndex and targetIndex <= activeIndex then
				activeIndex = activeIndex + 1
			end
			self.current_index = activeIndex + 1
		end
	end
	return action
end

function PActionQueue:executeAction(action)
	local timedActions
	if action.Kind == "Batched" then
		timedActions = action:renew(self.player)
	else
		local timedAction = action:renew(self.player)
		if timedAction then
			timedActions = {timedAction}
		end
	end
	if not timedActions or not timedActions[1]
	or timedActions[1].deserializeError
	then
		self:stop()
		return
	end
	self.batch = timedActions
	self:hookAction(timedActions[1], action.Kind == "Batched")
	for _, timedAction in ipairs(timedActions) do
		PHook.ISTimedActionQueue_add(timedAction)
	end
end

function PActionQueue:prepareRepeat(action)
	local previous = self.actions[self.current_index - 1]

	if not action:isSupported()
	or not previous
	or not previous:isSupported()
	or (previous.Kind == "Special"
		and previous.ActionSubType == "Repeat")
	then
		PLib.L:warn("Invalid Repeat action or no repeatable previous action")
		PLib.N:warn(
			getText("UI_PLib_InvalidRepeatAction")
		)
		self:stop()
		return false
	end

	self.pendingRepeat = {
		action = previous,
		remaining = action.ActionArgsSerialized.Count - 1,
	}
	self.current_index = self.current_index + 1
	return true
end

function PActionQueue:next()
	if self.pendingRepeat then
		if self.pendingRepeat.remaining > 0 then
			self.pendingRepeat.remaining =
				self.pendingRepeat.remaining - 1
			self:executeAction(self.pendingRepeat.action)
			return
		end
		self.pendingRepeat = nil
	end
	self.action_ui_list.selected = self.current_index

	-- when error occurs
	if self.current_index == 0 then
		self:stop()
		return
	end

	if self.current_index > #self.actions then
		self:finish()
		return
	end

	local action = self.actions[self.current_index]

	if action.Kind == "Special"
	and action.ActionSubType == "Repeat"
	then
		if not self:prepareRepeat(action) then
			return
		end
		return self:next()
	else
		self.current_index = self.current_index + 1
		self:executeAction(action)
		return
	end
end

function PActionQueue.deserializeAction(serialized)
	if serialized.Kind == "Batched" then
		return PActionBatch.newFromSerialized(serialized)
	elseif serialized.Kind == "Special" then
		return PSpecialAction.newFromSerialized(serialized)
	else
		return PAction.newFromSerialized(serialized)
	end
	return nil
end

local function checkSerialized(serialized)
	local action = PActionQueue.deserializeAction(serialized)

	if action.Kind ~= "Special" then
		local first = action.First or action
		if not PTimedActionId[first.ActionSubType].BaseObject
			or type(first.ActionArgsSerialized) ~= "table" then
			return false
		end
	end

	if action.Kind == "Batched" then
		local itemValues = action.PerItemArgs[action.First.ActionBatch[1]]
		if type(action.CommonArgs) ~= "table"
			or type(itemValues.ids) ~= "table" then
			return false
		end
	end

	return type(PActionDisplay.get(action)) == "string"
end

function PActionQueue.isValidSerialized(serialized)
	local success, valid = pcall(checkSerialized, serialized)
	return success and valid
end
