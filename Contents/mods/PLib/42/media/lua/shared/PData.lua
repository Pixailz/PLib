PData = PData or ISBaseObject:derive("PData")

local escapes = {
	['\\'] = '\\\\',
	['"'] = '\\"',
	['\n'] = '\\n',
	['\r'] = '\\r',
	['\t'] = '\\t',
	['\b'] = '\\b',
	['\f'] = '\\f',
}

local function encodeString(value)
	return '"' .. value:gsub('[%z\1-\31\\"]', function(char)
		return escapes[char] or string.format("\\%03d", string.byte(char))
	end) .. '"'
end

local function encodeValue(value, depth, stack, indent)
	local kind = type(value)

	if kind == "string" then
		return encodeString(value)
	elseif kind == "number" then
		if value ~= value or math.abs(value) == math.huge then
			error("Invalid number")
		end

		return tostring(value)
	elseif kind == "boolean" or kind == "nil" then
		return tostring(value)
	elseif kind ~= "table" then
		error("Unsupported type: " .. kind)
	end

	if stack[value] then
		error("Circular reference")
	end

	stack[value] = true

	local result = {}
	local currentIndent = string.rep(indent, depth)
	local childIndent = string.rep(indent, depth + 1)

	local count = 0
	local max = 0
	local isArray = true

	for key in pairs(value) do
		if type(key) ~= "number" or key < 1 or key % 1 ~= 0 then
			isArray = false
			break
		end

		count = count + 1
		max = math.max(max, key)
	end

	isArray = isArray and count > 0 and count == max

	if isArray then
		for i = 1, max do
			result[#result + 1] = childIndent
				.. encodeValue(value[i], depth + 1, stack, indent)
		end
	else
		for key, item in pairs(value) do
			local keyType = type(key)

			if keyType ~= "string" and keyType ~= "number" and keyType ~= "boolean" then
				error("Unsupported key type: " .. keyType)
			end

			local encodedKey = keyType == "string"
				and encodeString(key)
				or tostring(key)

			result[#result + 1] = childIndent
				.. "[" .. encodedKey .. "] = "
				.. encodeValue(item, depth + 1, stack, indent)
		end
	end

	stack[value] = nil

	if #result == 0 then
		return "{}"
	end

	if indent == "" then
		for i, line in ipairs(result) do
			result[i] = line:gsub("^%s+", "")
		end

		return "{" .. table.concat(result, ",") .. "}"
	end

	return "{\n"
		.. table.concat(result, ",\n")
		.. "\n" .. currentIndent .. "}"
end

function PData.encode(value, indent)
	indent = indent or "\t"

	if type(indent) ~= "string" then
		error("Indent must be a string")
	end

	return "return " .. encodeValue(value, 0, {}, indent)
end

function PData.decode(source)
    if type(source) ~= "string" then
        error("Expected a string")
    end

    if source:byte(1) == 27 then
        error("Lua bytecode is not supported")
    end

    if type(loadstring) ~= "function" then
        error("loadstring is unavailable")
    end

    local chunk, err = loadstring(source)
    if not chunk then
        error(err)
    end

    if type(setfenv) ~= "function" then
        error("setfenv is unavailable")
    end

    setfenv(chunk, {})

    local success, result = pcall(chunk)
    if not success then
        error(result)
    end

    if type(result) ~= "table" then
        error("Decoded data must be a table")
    end

    return result
end
