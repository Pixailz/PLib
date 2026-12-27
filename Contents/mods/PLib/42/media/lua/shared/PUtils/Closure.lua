local cache = setmetatable({}, { __mode = "k" })
local scanned = {}

function PUtils.findClosureName(target)
    if cache[target] then return cache[target] end

    local file = getFilenameOfClosure(target)
    if not file then return nil end

    if not scanned[file] then
        for _, entry in ipairs(getFunctionsForFile(file) or {}) do
            local fn = _G

            for part in entry[1]:gsub(":", "."):gmatch("[^%.]+") do
                fn = fn and fn[part]
            end

            if type(fn) == "function" then
                cache[fn] = entry[1]
            end
        end

        scanned[file] = true
    end

    return cache[target]
end
