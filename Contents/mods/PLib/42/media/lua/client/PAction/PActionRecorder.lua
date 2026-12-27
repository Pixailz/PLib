PActionRecorder = PActionRecorder or ISBaseObject:derive("PActionRecorder")

function PActionRecorder.onTimedAction(raw_action, ...)
    if raw_action and raw_action.isPAction then
        PActionRecorder.reset()
        return PHook.ISTimedActionQueue_add(raw_action, ...)
    end

    local paction = PAction:new(raw_action)

    if PActionRecorder.LastActionBatch then
        if PActionRecorder.LastActionBatch:canAddAction(paction) then
            PActionRecorder.LastActionBatch:addAction(paction)
            PActionDisplay.updateLastInList(
                PHook.RecordList, PActionRecorder.LastActionBatch
            )
        else
            PActionRecorder.LastActionBatch = nil
            PActionRecorder.LastActionAdded = paction
            PActionDisplay.addToList(
                PHook.RecordList, paction
            )
        end
    else
        if PActionRecorder.LastActionAdded
        and PActionBatch.canBatchAction(
            PActionRecorder.LastActionAdded,
            paction
        ) then
            PActionRecorder.LastActionBatch = PActionBatch:new(
                PActionRecorder.LastActionAdded
            )
            PActionRecorder.LastActionBatch:addAction(paction)
            PActionDisplay.replaceLastInList(
                PHook.RecordList, PActionRecorder.LastActionBatch
            )
            PActionRecorder.LastActionAdded = nil
        else
            PActionRecorder.LastActionAdded = paction
            PActionDisplay.addToList(
                PHook.RecordList, paction
            )
        end
    end

    return PHook.ISTimedActionQueue_add(raw_action, ...)
end

function PActionRecorder.reset()
    PActionRecorder.LastActionAdded = nil
    PActionRecorder.LastActionBatch = nil
end

PActionRecorder.reset()
