function PUtils.string_split(str, sep)
   local sep = sep or ":"
   local fields = {}
   local pattern = string.format("([^%s]+)", sep)
   str:gsub(pattern, function(c)
		fields[#fields+1] = c end
	)
   return fields
end
