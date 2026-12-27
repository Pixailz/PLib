function PActionQueue:hookAction(action, isBatched)
	if isBatched == true then
		self:hookPerform(action, isBatched)
	else
		self:hookOnCompleted(action)
	end
	self:hookStop(action)
end

local DELAY_NEXT_ACTION = 5 -- frames (ou 3-5 frames pour la physique)

local function delayFrames(player, frames, callback)
	local delayAction = PDelayAction:new(player, frames, callback)
	PHook.ISTimedActionQueue_add(delayAction)
end

function PActionQueue:hookPerform(action, isBatched)
	local originalPerform = action.perform
	action.perform = function(actionSelf)
		originalPerform(actionSelf)
		if isBatched and #actionSelf.queueList > 0 then
			return
		end
		delayFrames(self.player, DELAY_NEXT_ACTION, function()
			if self.current_index > 0 then
				self:next()
			end
		end)
	end
end

function PActionQueue:hookOnCompleted(action)
	if not action.complete then
		self:hookPerform(action, false)
		return
	end
	local originalComplete = action.complete
	action.complete = function(actionSelf)
		local res = originalComplete(actionSelf)
		if res then
			delayFrames(self.player, DELAY_NEXT_ACTION, function()
				if self.current_index > 0 then
					self:next()
				end
			end)
		end
		return res
	end
end

function PActionQueue:hookStop(action)
	local originalStop = action.stop
	action.stop = function(actionSelf)
		originalStop(actionSelf)
		if self.current_index ~= 0 then
			self:stop()
		end
	end
end
