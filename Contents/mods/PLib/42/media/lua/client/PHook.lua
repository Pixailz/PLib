PHook = PHook or ISBaseObject:derive("PHook")
PHook.isRecording = PHook.isRecording or false
PHook.isHooked = PHook.isHooked or false

function PHook.enableHookOnTimedAction()
    PHook.isRecording = true
    PLib.L:debug("Enabled TimedAction Recording")
end

function PHook.addHookOnTimedAction(recordList)
	PHook.RecordList = recordList
	PHook.enableHookOnTimedAction()
end


function PHook.disableHookOnTimedAction()
	PHook.RecordList = nil
    PHook.isRecording = false
    PActionRecorder.reset()
    PLib.L:debug("Disabled TimedAction Recording")
end


function PHook.initHookOnTimedAction()
    if PHook.isHooked then return end
    PHook.ISTimedActionQueue_add = ISTimedActionQueue.add
    ISTimedActionQueue.add = function(action, ...)
        if not PHook.isRecording then
            return PHook.ISTimedActionQueue_add(action, ...)
        end

        return PActionRecorder.onTimedAction(action, ...)
    end
    PHook.isHooked = true
    PLib.L:debug("Inited TimedAction Hook")
end

function PHook.OnGameStart()
	PLib.N = PNotify:new()
	PHook.initHookOnTimedAction()
end

function PHook.OnMainMenuEnter()
	PLib.N = nil
	PHook.disableHookOnTimedAction()
end

if not PHook.HookInstalled then
	Events.OnGameStart.Add(PHook.OnGameStart)
	Events.OnMainMenuEnter.Add(PHook.OnMainMenuEnter)
	PHook.HookInstalled = true
	PLib.L:debug("Added Menu hook")
end
