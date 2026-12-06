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
	global = "debug.getproto",
	dependencies = {
		checks = {
			"debug.debug.getconstants",
			"debug.debug.getconstant",
			"debug.debug.setconstant",
			"debug.debug.getinfo",
			"debug.debug.getprotos",
		},
	},
	aliases = {
		"getproto",
	},
	cases = {
		{
			id = "introspect",
			run = function(self)
				local originalFunction = loadstring([[
		return function()
			local function MYRIAD(_, _, ...) return "MYRI_1" end
			return function() return "MYRI_2" end
		end
	]])()

				self._fn = originalFunction

				local firstProto = debug.getproto(originalFunction, 1)
				local success, errorOrName, numberOfArgs, isVariableArgs = pcall(debug.info, firstProto, "na")
				if success then
					self._info = true
					self._errorOrName = errorOrName
					self._numberOfArgs = numberOfArgs
					self._isVariableArgs = isVariableArgs
				end

				if not success then
					return {
						status = 500,
						message = "Proto is not introspectable via debug.info",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "signature",
			run = function(self)
				if not self._info then
					return { status = 200, message = "Passed" }
				end

				local errorOrName = self._errorOrName
				local numberOfArgs = self._numberOfArgs
				local isVariableArgs = self._isVariableArgs
				if errorOrName ~= "MYRIAD" or numberOfArgs ~= 2 or not isVariableArgs then
					return {
						status = 500,
						message = "The information from Proto does not match",
					}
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
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local inactive = debug.getproto(self._fn, 1)
				local falseOk, inactiveFalse = pcall(debug.getproto, self._fn, 1, false)
				if not falseOk then
					return {
						status = 500,
						message = "getproto rejected an inactive proto",
					}
				end

				local problem = pick(
					inactiveProblem(inactive, "MYRI_1", "MYRIAD"),
					inactiveProblem(inactiveFalse, "MYRI_1", "MYRIAD")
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
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local first = debug.getproto(self._fn, 1)
				local second = debug.getproto(self._fn, 2)
				local again = debug.getproto(self._fn, 1, false)
				if type(first) ~= "userdata" or type(second) ~= "userdata" or type(again) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local firstHash = codeHash(first)
				local secondHash = codeHash(second)
				if not firstHash or not secondHash or again.CodeHash ~= firstHash or firstHash == secondHash then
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
			id = "constants",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local first = debug.getproto(self._fn, 1)
				local second = debug.getproto(self._fn, 2)
				if type(first) ~= "userdata" or type(second) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local function hasConstant(proto, expected)
					local ok, constants = pcall(debug.getconstants, proto)
					if not ok or type(constants) ~= "table" then
						return false
					end

					for _, value in pairs(constants) do
						if value == expected then
							return true
						end
					end

					return false
				end

				if not hasConstant(first, "MYRI_1") or not hasConstant(second, "MYRI_2") then
					return {
						status = 500,
						message = "Constants did not match the proto",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "info",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local proxy = debug.getproto(self._fn, 1)
				if type(proxy) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local ok, info = pcall(debug.getinfo, proxy)
				if
					not ok
					or type(info) ~= "table"
					or info.name ~= "MYRIAD"
					or info.numparams ~= 2
					or info.nups ~= 0
					or info.func ~= proxy
				then
					return {
						status = 500,
						message = "debug.getinfo did not describe the proto",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "children",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local proxy = debug.getproto(self._fn, 1)
				if type(proxy) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local ok, nested = pcall(debug.getprotos, proxy)
				local nestedCount = 0
				if ok and type(nested) == "table" then
					for _ in pairs(nested) do
						nestedCount += 1
					end
				end

				if not ok or nestedCount ~= 0 or pcall(debug.getproto, proxy, 1) then
					return {
						status = 500,
						message = "ProtoProxy reported a nested proto",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "first-proto",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local firstProtoActive = debug.getproto(self._fn, 1, true)
				if type(firstProtoActive) ~= "table" or not firstProtoActive[1] then
					return { status = 500, message = "getproto did not return proto" }
				end

				self._first = firstProtoActive
				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "first-callable",
			run = function(self)
				if type(self._first) ~= "table" or not self._first[1] then
					return { status = 200, message = "Passed" }
				end

				local firstProtoActive = self._first
				if type(firstProtoActive[1]) ~= "function" then
					return { status = 500, message = "getproto(active=true) result[1] is not callable" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "first-call",
			run = function(self)
				if type(self._first) ~= "table" or type(self._first[1]) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local firstProtoActive = self._first
				if firstProtoActive[1]() ~= "MYRI_1" then
					return { status = 500, message = "Proto returned incorrect value when called" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "second-proto",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local secondProtoActive = debug.getproto(self._fn, 2, true)
				if type(secondProtoActive) ~= "table" or not secondProtoActive[1] then
					return { status = 500, message = "getproto did not return proto" }
				end

				self._second = secondProtoActive
				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "second-callable",
			run = function(self)
				if type(self._second) ~= "table" or not self._second[1] then
					return { status = 200, message = "Passed" }
				end

				local secondProtoActive = self._second
				if type(secondProtoActive[1]) ~= "function" then
					return { status = 500, message = "getproto(active=true) result[1] is not callable" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "second-call",
			run = function(self)
				if type(self._second) ~= "table" or type(self._second[1]) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local secondProtoActive = self._second
				if secondProtoActive[1]() ~= "MYRI_2" then
					return { status = 500, message = "Proto returned incorrect value when called" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "bounds",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local function accepted(index)
					return pcall(debug.getproto, self._fn, index) or pcall(debug.getproto, self._fn, index, true)
				end

				if accepted(0) or accepted(8) then
					return {
						status = 500,
						message = "getproto accepted an invalid index",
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
				if pcall(debug.getproto, print, 1) or pcall(debug.getproto, print, 1, true) then
					return { status = 500, message = "getproto should error when given a C closure" }
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
		{
			id = "write",
			run = function(self)
				if type(self._fn) ~= "function" then
					return { status = 200, message = "Passed" }
				end

				local proxy = debug.getproto(self._fn, 1)
				if type(proxy) ~= "userdata" then
					return { status = 200, message = "Passed" }
				end

				local listedOk, constants = pcall(debug.getconstants, proxy)
				local index = nil
				if listedOk and type(constants) == "table" then
					for key, value in pairs(constants) do
						if value == "MYRI_1" then
							index = key
							break
						end
					end
				end

				if index == nil then
					return {
						status = 500,
						message = "Constants did not match the proto",
					}
				end

				local wrote, writeError = pcall(debug.setconstant, proxy, index, "kelp-mark")
				if not wrote then
					return {
						status = 500,
						message = tostring(writeError),
					}
				end

				local readOk, readValue = pcall(debug.getconstant, proxy, index)
				pcall(debug.setconstant, proxy, index, "MYRI_1")
				if not readOk or readValue ~= "kelp-mark" then
					return {
						status = 500,
						message = "setconstant did not change the proto",
					}
				end

				return {
					status = 200,
					message = `Passed`,
				}
			end,
		},
	},
}
