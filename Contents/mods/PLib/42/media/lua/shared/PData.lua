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

local unescapes = {}
for char, escaped in pairs(escapes) do
	unescapes[escaped:sub(2)] = char
end

local decodeValue

local function skipSpaces(source, pos)
	local _, last = source:find("^%s*", pos)
	return last + 1
end

local function expect(source, pos, char)
	if not pos then return nil end
	pos = skipSpaces(source, pos)
	if source:sub(pos, pos) ~= char then
		PLib.L:error("Expected '" .. char .. "' at character " .. pos)
		return nil
	end
	return pos + 1
end

local function decodeString(source, pos)
	local parts = {}

	while true do
		local _, last = source:find('^[^"\\]*', pos)
		parts[#parts + 1] = source:sub(pos, last)
		pos = last + 1

		if source:sub(pos, pos) == '"' then
			return table.concat(parts), pos + 1
		end

		local char = unescapes[source:sub(pos + 1, pos + 1)]
		local code = source:sub(pos + 1, pos + 3)

		if char then
			parts[#parts + 1] = char
			pos = pos + 2
		elseif code:find("^%d%d%d$") and tonumber(code) < 256 then
			parts[#parts + 1] = string.char(tonumber(code))
			pos = pos + 4
		else
			PLib.L:error("Invalid string at character " .. pos)
			return nil
		end
	end
end

local function decodeTable(source, pos)
	local result = {}
	local index = 1

	while true do
		pos = skipSpaces(source, pos)

		if source:sub(pos, pos) == "}" then
			return result, pos + 1
		end

		local key, value

		if source:sub(pos, pos) == "[" then
			key, pos = decodeValue(source, pos + 1)
			if type(key) == "table" then
				PLib.L:error("Invalid key at character " .. pos)
				return nil
			end
			pos = expect(source, expect(source, pos, "]"), "=")
		else
			key = index
			index = index + 1
		end

		value, pos = decodeValue(source, pos)
		if not pos then return nil end
		result[key] = value

		pos = skipSpaces(source, pos)
		if source:sub(pos, pos) ~= "}" then
			pos = expect(source, pos, ",")
			if not pos then return nil end
		end
	end
end

decodeValue = function(source, pos)
	if not pos then return nil end
	pos = skipSpaces(source, pos)
	local char = source:sub(pos, pos)

	if char == '"' then
		return decodeString(source, pos + 1)
	elseif char == "{" then
		return decodeTable(source, pos + 1)
	end

	local _, last = source:find("^[%w%.%+%-]*", pos)
	local word = source:sub(pos, last)

	if word == "true" then
		return true, last + 1
	elseif word == "false" then
		return false, last + 1
	end

	local number = word:find("^%-?%d") and tonumber(word)
	if not number or math.abs(number) == math.huge then
		PLib.L:error("Invalid value at character " .. pos)
		return nil
	end

	return number, last + 1
end

function PData.decode(source)
	if type(source) ~= "string" then
		PLib.L:error("Expected a string")
		return nil
	end

	local _, last = source:find("^%s*return%s")
	if not last then
		PLib.L:error("Data must start with return")
		return nil
	end

	local result, pos = decodeValue(source, last + 1)
	if not pos then return nil end
	pos = skipSpaces(source, pos)

	if pos <= #source then
		PLib.L:error("Unexpected text at character " .. pos)
		return nil
	end

	if type(result) ~= "table" then
		PLib.L:error("Decoded data must be a table")
		return nil
	end

	return result
end
