-- Minimal JSON decoder (NOBORU has none). Objects become tables, arrays become lists, null is nil.
local jsonDecode
do
	local escapes = {['"'] = '"', ["\\"] = "\\", ["/"] = "/", b = "\b", f = "\f", n = "\n", r = "\r", t = "\t"}
	local parseValue

	local function skip(s, i)
		return s:find("[^ \t\r\n]", i) or #s + 1
	end

	local function parseString(s, i)
		-- s:sub(i, i) is the opening quote
		local parts, j = {}, i + 1
		while true do
			local k = s:find('["\\]', j)
			if not k then
				error("unterminated string")
			end
			parts[#parts + 1] = s:sub(j, k - 1)
			if s:sub(k, k) == '"' then
				return table.concat(parts), k + 1
			end
			local c = s:sub(k + 1, k + 1)
			if c == "u" then
				local code = tonumber(s:sub(k + 2, k + 5), 16) or 63
				j = k + 6
				if code >= 0xD800 and code <= 0xDBFF and s:sub(j, j + 1) == "\\u" then
					local low = tonumber(s:sub(j + 2, j + 5), 16) or 0
					code = 0x10000 + (code - 0xD800) * 0x400 + (low - 0xDC00)
					j = j + 6
				end
				parts[#parts + 1] = u8c(code)
			else
				parts[#parts + 1] = escapes[c] or c
				j = k + 2
			end
		end
	end

	function parseValue(s, i)
		i = skip(s, i)
		local c = s:sub(i, i)
		if c == "{" then
			local obj = {}
			i = skip(s, i + 1)
			if s:sub(i, i) == "}" then
				return obj, i + 1
			end
			while true do
				local key
				key, i = parseString(s, skip(s, i))
				i = skip(s, i)
				if s:sub(i, i) ~= ":" then
					error("expected ':' at " .. i)
				end
				obj[key], i = parseValue(s, i + 1)
				i = skip(s, i)
				c = s:sub(i, i)
				if c == "}" then
					return obj, i + 1
				elseif c ~= "," then
					error("expected ',' or '}' at " .. i)
				end
				i = i + 1
			end
		elseif c == "[" then
			local arr, n = {}, 0
			i = skip(s, i + 1)
			if s:sub(i, i) == "]" then
				return arr, i + 1
			end
			while true do
				n = n + 1
				arr[n], i = parseValue(s, i)
				i = skip(s, i)
				c = s:sub(i, i)
				if c == "]" then
					return arr, i + 1
				elseif c ~= "," then
					error("expected ',' or ']' at " .. i)
				end
				i = i + 1
			end
		elseif c == '"' then
			return parseString(s, i)
		elseif s:sub(i, i + 3) == "true" then
			return true, i + 4
		elseif s:sub(i, i + 4) == "false" then
			return false, i + 5
		elseif s:sub(i, i + 3) == "null" then
			return nil, i + 4
		end
		local num = s:match("^-?%d+%.?%d*[eE]?[-+]?%d*", i)
		if not num or num == "" then
			error("unexpected character at " .. i)
		end
		return tonumber(num), i + #num
	end

	-- Returns the decoded value, or nil if `text` isn't valid JSON.
	jsonDecode = function(text)
		local ok, value = pcall(parseValue, text or "", 1)
		if ok then
			return value
		end
		return nil
	end
end
