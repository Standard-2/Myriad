--!nocheck
--!nolint

local function inactiveProblem(proto, body, expectedName)
	local called, value = pcall(proto)
	if called and value == body then
		return {
			status = 500,
			message = "Inactive proto ran the nested function",
		}
	end

	local infoOk, name = pcall(debug.info, proto, "n")
	if not infoOk then
		return {
			status = 500,
			message = "Inactive proto was not introspectable",
		}
	end

	if name ~= expectedName then
		return {
			status = 500,
			message = "The information from Proto does not match",
		}
	end

	if type(proto) ~= "userdata" then
		return {
			status = 201,
			message = "ProtoProxy should be a userdata",
		}
	end

	local countOk, count = pcall(function()
		return select("#", proto())
	end)
	if not countOk or count ~= 0 then
		return {
			status = 500,
			message = "Inactive proto returned a value",
		}
	end
end

local function codeHash(proto)
	local hash = proto.CodeHash
	if type(hash) ~= "number" or hash % 1 ~= 0 or hash < -2147483648 or hash > 2147483647 then
		return nil
	end

	return hash
end

local function pick(left, right)
	if left and left.status == 500 then
		return left
	end
	if right and right.status == 500 then
		return right
	end
	return left or right
end

return {
	global = "debug.getprotos",
	aliases = {
		"getprotos",
	},
	cases = {
		{
			id = "count",
			run = function(self)
				local originalFunction = loadstring([[
					return function()
						local function MYRI1()
							return "MYRI1"
						end
						local function MYRI2()
							return "MYRI2"
						end
					end
				]])()

				self._fn = originalFunction

				local protos = debug.getprotos(originalFunction)
				self._protos = protos
				if type(protos) ~= "table" or #protos ~= 2 then
					return { status = 500, message = "Incorrect proto count" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "unique",
			run = function(self)
				if type(self._protos) ~= "table" then
					return { status = 200, message = "Passed" }
				end

				local protos = self._protos
				if protos[1] == protos[2] then
					return { status = 500, message = "Protos aren't unique." }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "inactive",
			run = function(self)
				if
					type(self._protos) ~= "table"
					or type(self._protos[1]) == "nil"
					or type(self._protos[2]) == "nil"
				then
					return { status = 200, message = "Passed" }
				end

				local problem = pick(
					inactiveProblem(self._protos[1], "MYRI1", "MYRI1"),
					inactiveProblem(self._protos[2], "MYRI2", "MYRI2")
				)
				if problem then
					return problem
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "hash",
			run = function(self)
				if type(self._fn) ~= "function" or type(self._protos) ~= "table" then
					return { status = 200, message = "Passed" }
				end

				local first = self._protos[1]
				local second = self._protos[2]
				if type(first) ~= "userdata" or type(second) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local firstHash = codeHash(first)
				local secondHash = codeHash(second)
				local fromGetproto = debug.getproto(self._fn, 1)
				local secondFromGetproto = debug.getproto(self._fn, 2)
				if
					not firstHash
					or not secondHash
					or type(fromGetproto) ~= "userdata"
					or type(secondFromGetproto) ~= "userdata"
					or fromGetproto.CodeHash ~= firstHash
					or secondFromGetproto.CodeHash ~= secondHash
				then
					return {
						status = 500,
						message = "CodeHash did not follow the proto",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "cclosure",
			run = function(self)
				if pcall(debug.getprotos, print) then
					return { status = 500, message = "getprotos should error when given a C closure" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
	},
}
