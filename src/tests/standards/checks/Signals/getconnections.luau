--!nocheck
--!nolint

local function cleanup(self)
	if self._conn then
		self._conn:Disconnect()
	end
	self._conn = nil
	self._connObj = nil
end

local function checkProperty(self, prop)
	if not self._conn or not self._connObj then
		return {
			status = 200,
			message = "Passed",
		}
	end

	local connObj = self._connObj
	local ps, val = pcall(function()
		return connObj[prop]
	end)
	if not ps or val == nil then
		cleanup(self)
		return {
			status = 500,
			message = `ConnectionProxy missing property: {prop}`,
		}
	end

	return {
		status = 200,
		message = "Passed",
	}
end

local function report(status, message)
	return {
		status = status,
		message = message,
	}
end

local function capture(...)
	return { n = select("#", ...), ... }
end

local function drop(event)
	event:Destroy()
end

local function unblock(event)
	pcall(function()
		event:Fire()
	end)
	event:Destroy()
end

local function park(event)
	local waiter
	local got
	task.spawn(function()
		waiter = coroutine.running()
		got = capture(event.Event:Wait())
	end)
	task.wait()
	return waiter, function()
		return got
	end
end

return {
	global = "getconnections",
	type = "function",
	cases = {
		{
			id = "fetch",
			run = function(self)
				local Event = Instance.new("BindableEvent")

				self._called = false
				local function handler()
					self._called = true
				end

				self._handler = handler
				local conn = Event.Event:Connect(handler)

				self._event = Event
				self._conn = conn

				local s, connections = pcall(function()
					return getconnections(Event.Event)
				end)

				if not s then
					cleanup(self)
					return {
						status = 0,
						message = `Ambiguous error: {connections}`,
					}
				end

				self._connections = connections

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "type",
			run = function(self)
				if not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if type(self._connections) ~= "table" then
					cleanup(self)
					return {
						status = 500,
						message = "Return type is not a table",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "count",
			run = function(self)
				if not self._conn or type(self._connections) ~= "table" then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connections = self._connections
				if #connections ~= 1 then
					cleanup(self)
					return {
						status = 500,
						message = `Expected 1 connection but found {#connections}`,
					}
				end

				self._connObj = connections[1]

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		-- Properties
		{
			id = "prop-enabled",
			run = function(self)
				return checkProperty(self, "Enabled")
			end,
		},
		{
			id = "prop-foreign-state",
			run = function(self)
				return checkProperty(self, "ForeignState")
			end,
		},
		{
			id = "prop-lua-connection",
			run = function(self)
				return checkProperty(self, "LuaConnection")
			end,
		},
		{
			id = "prop-function",
			run = function(self)
				return checkProperty(self, "Function")
			end,
		},
		{
			id = "prop-thread",
			run = function(self)
				return checkProperty(self, "Thread")
			end,
		},
		{
			id = "prop-fire",
			run = function(self)
				return checkProperty(self, "Fire")
			end,
		},
		{
			id = "prop-defer",
			run = function(self)
				return checkProperty(self, "Defer")
			end,
		},
		{
			id = "prop-disconnect",
			run = function(self)
				return checkProperty(self, "Disconnect")
			end,
		},
		{
			id = "prop-disable",
			run = function(self)
				return checkProperty(self, "Disable")
			end,
		},
		{
			id = "prop-enable",
			run = function(self)
				return checkProperty(self, "Enable")
			end,
		},
		{
			id = "starts-enabled",
			run = function(self)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.Enabled ~= true then
					cleanup(self)
					return {
						status = 500,
						message = "Enabled was not true for a new connection",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "lua",
			run = function(self)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.LuaConnection ~= true then
					cleanup(self)
					return {
						status = 500,
						message = "LuaConnection was not true for a Luau connection",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "foreign",
			run = function(self)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.ForeignState ~= false then
					cleanup(self)
					return {
						status = 500,
						message = "ForeignState was true for a connection created here",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "function",
			run = function(self)
				if not self._conn or not self._connObj or not self._handler then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.Function ~= self._handler then
					cleanup(self)
					return {
						status = 500,
						message = "Function was not the connected callback",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "thread",
			run = function(self)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if type(self._connObj.Thread) ~= "thread" then
					cleanup(self)
					return {
						status = 500,
						message = "Thread was not a thread",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		-- ConnectionProxy
		{
			id = "fire",
			run = function(self)
				if not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local fs, fe = pcall(function()
					connObj:Fire()
				end)

				task.wait()

				if not fs then
					cleanup(self)
					return {
						status = 500,
						message = `Errored calling ConnectionProxy:Fire() - {fe}`,
					}
				end

				self._fireRan = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "fired",
			run = function(self)
				if not self._fireRan or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if not self._called then
					cleanup(self)
					return {
						status = 500,
						message = "Handler was not called when invoking ConnectionProxy:Fire()",
					}
				end

				self._called = false
				self._handlerSeen = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		-- Disable
		{
			id = "disable",
			run = function(self)
				if not self._handlerSeen or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local ds, de = pcall(function()
					connObj:Disable()
				end)

				if not ds then
					cleanup(self)
					return {
						status = 500,
						message = `Errored calling ConnectionProxy:Disable() - {de}`,
					}
				end

				self._disableRan = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "disabled",
			run = function(self)
				if not self._disableRan or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.Enabled ~= false then
					cleanup(self)
					return {
						status = 500,
						message = "Enabled property not set to false after calling Disable()",
					}
				end

				self._disabled = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "disabled-signal",
			run = function(self)
				if not self._disabled or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				self._event:Fire()
				task.wait()
				if self._called then
					cleanup(self)
					return {
						status = 500,
						message = "Handler was called after being disabled",
					}
				end

				self._silenceChecked = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		-- Enable
		{
			id = "enable",
			run = function(self)
				if not self._silenceChecked or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local es, ee = pcall(function()
					connObj:Enable()
				end)

				if not es then
					cleanup(self)
					return {
						status = 500,
						message = `Errored calling ConnectionProxy:Enable() - {ee}`,
					}
				end

				self._enableRan = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "enabled",
			run = function(self)
				if not self._enableRan or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				if self._connObj.Enabled ~= true then
					cleanup(self)
					return {
						status = 500,
						message = "Enabled property not set to true after calling Enable()",
					}
				end

				self._enabled = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "reenabled",
			run = function(self)
				if not self._enabled or not self._conn then
					return {
						status = 200,
						message = "Passed",
					}
				end

				self._event:Fire()
				task.wait()
				if not self._called then
					cleanup(self)
					return {
						status = 500,
						message = "Handler was not called after being re-enabled",
					}
				end

				self._reenabled = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		-- Disconnect
		{
			id = "disconnect",
			run = function(self)
				if not self._reenabled or not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local discs, disce = pcall(function()
					connObj:Disconnect()
				end)

				if not discs then
					return {
						status = 500,
						message = `Errored calling ConnectionProxy:Disconnect() - {disce}`,
					}
				end

				self._disconnected = true

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "disconnected",
			run = function(self)
				if not self._disconnected or not self._conn or not self._connObj then
					return {
						status = 200,
						message = "Passed",
					}
				end

				local connObj = self._connObj
				local conn = self._conn
				if connObj.Enabled ~= false and conn.Connected ~= false then
					return {
						status = 500,
						message = "Connection did not successfully disconnect when invoking ConnectionProxy:Disconnect()",
					}
				end

				return {
					status = 200,
					message = "Passed",
				}
			end,
		},
		{
			id = "defer",
			run = function()
				local event = Instance.new("BindableEvent")
				local got
				local function handler(...)
					got = capture(...)
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Defer had no connection to call")
				end

				local called, err = pcall(function()
					proxy:Defer("brine", 9)
				end)
				if not called then
					drop(event)
					return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
				end
				if got ~= nil then
					drop(event)
					return report(500, "Defer ran the callback before the caller yielded")
				end

				task.wait()
				drop(event)
				if got == nil or got.n ~= 2 or got[1] ~= "brine" or got[2] ~= 9 then
					return report(500, "Defer did not deliver the arguments")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "defer-arity",
			run = function()
				local event = Instance.new("BindableEvent")
				local logs = {}
				local function handler(...)
					table.insert(logs, capture(...))
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Defer had no connection to call")
				end

				local called, err = pcall(function()
					proxy:Defer()
					proxy:Defer(nil)
				end)
				if not called then
					drop(event)
					return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
				end
				if #logs ~= 0 then
					drop(event)
					return report(500, "Defer ran the callback before the caller yielded")
				end

				task.wait()
				drop(event)
				if #logs ~= 2 or logs[1].n ~= 0 or logs[2].n ~= 1 or logs[2][1] ~= nil then
					return report(500, "Defer did not preserve the argument count")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "defer-queue",
			run = function()
				local event = Instance.new("BindableEvent")
				local logs = {}
				local words = { "slate", "amber", "pebble", "mica", "brine" }
				local function handler(word)
					table.insert(logs, word)
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Defer had no connection to call")
				end

				for _, word in words do
					local called, err = pcall(function()
						proxy:Defer(word)
					end)
					if not called then
						drop(event)
						return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
					end
				end
				if #logs ~= 0 then
					drop(event)
					return report(500, "Defer ran the callback before the caller yielded")
				end

				task.wait()
				drop(event)
				if #logs ~= #words then
					return report(500, "Defer did not deliver the queued arguments")
				end
				for index, word in words do
					if logs[index] ~= word then
						return report(500, "Defer did not keep the queued order")
					end
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "fire-args",
			run = function()
				local event = Instance.new("BindableEvent")
				local got
				local function handler(...)
					got = capture(...)
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Fire had no connection to call")
				end

				local called, err = pcall(function()
					proxy:Fire("mica", nil, 4)
				end)
				drop(event)
				if not called then
					return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
				end
				if got == nil then
					return report(500, "Fire did not run the callback before it returned")
				end
				if got.n ~= 3 or got[1] ~= "mica" or got[2] ~= nil or got[3] ~= 4 then
					return report(500, "Fire did not deliver the arguments")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "wait-listed",
			run = function()
				local event = Instance.new("BindableEvent")
				local waiter = park(event)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					unblock(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy
				if type(list) == "table" then
					for _, item in list do
						if item.Thread == waiter then
							proxy = item
						end
					end
				end
				if not proxy then
					unblock(event)
					return report(500, "The waiting connection was not listed")
				end
				if proxy.Function ~= nil then
					unblock(event)
					return report(500, "The waiting connection had a callback")
				end
				if proxy.Thread ~= waiter then
					unblock(event)
					return report(500, "The waiting connection thread was not the parked thread")
				end
				if proxy.ForeignState ~= false then
					unblock(event)
					return report(500, "The waiting connection was marked foreign")
				end
				if proxy.Enabled ~= true then
					unblock(event)
					return report(500, "The waiting connection was not enabled")
				end

				unblock(event)
				return report(200, "Passed")
			end,
		},
		{
			id = "wait-fire",
			run = function()
				local event = Instance.new("BindableEvent")
				local waiter, read = park(event)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					unblock(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy
				if type(list) == "table" then
					for _, item in list do
						if item.Thread == waiter then
							proxy = item
						end
					end
				end
				if not proxy then
					unblock(event)
					return report(500, "The waiting connection was not listed")
				end

				local called, err = pcall(function()
					proxy:Fire("quartz", 3)
				end)
				local got = read()
				if got == nil then
					unblock(event)
				else
					drop(event)
				end
				if not called then
					return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
				end
				if got == nil or got.n ~= 2 or got[1] ~= "quartz" or got[2] ~= 3 then
					return report(500, "Fire did not resume the waiting thread")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "wait-defer",
			run = function()
				local event = Instance.new("BindableEvent")
				local waiter, read = park(event)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					unblock(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy
				if type(list) == "table" then
					for _, item in list do
						if item.Thread == waiter then
							proxy = item
						end
					end
				end
				if not proxy then
					unblock(event)
					return report(500, "The waiting connection was not listed")
				end

				local called, err = pcall(function()
					proxy:Defer("kelp", 5)
				end)
				if not called then
					unblock(event)
					return report(500, `Errored calling ConnectionProxy:Defer() - {err}`)
				end
				if read() ~= nil then
					drop(event)
					return report(500, "Defer resumed the waiting thread before yielding")
				end

				task.wait()
				local got = read()
				if got == nil then
					unblock(event)
				else
					drop(event)
				end
				if got == nil or got.n ~= 2 or got[1] ~= "kelp" or got[2] ~= 5 then
					return report(500, "Defer did not resume the waiting thread")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "wait-one",
			run = function()
				local event = Instance.new("BindableEvent")
				local firstWaiter
				local firstGot
				local secondWaiter
				local secondGot
				task.spawn(function()
					firstWaiter = coroutine.running()
					firstGot = capture(event.Event:Wait())
				end)
				task.spawn(function()
					secondWaiter = coroutine.running()
					secondGot = capture(event.Event:Wait())
				end)
				task.wait()

				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					unblock(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local firstProxy
				local secondProxy
				if type(list) == "table" then
					for _, item in list do
						if item.Thread == firstWaiter then
							firstProxy = item
						elseif item.Thread == secondWaiter then
							secondProxy = item
						end
					end
				end
				if not firstProxy or not secondProxy then
					unblock(event)
					return report(500, "The waiting connection was not listed")
				end

				local called, err = pcall(function()
					firstProxy:Fire("pebble")
				end)
				if not called then
					unblock(event)
					return report(500, `Errored calling ConnectionProxy:Fire() - {err}`)
				end
				if secondGot ~= nil then
					pcall(function()
						secondProxy:Fire()
					end)
					drop(event)
					return report(500, "Fire resumed a different waiting thread")
				end
				if firstGot == nil or firstGot.n ~= 1 or firstGot[1] ~= "pebble" then
					unblock(event)
					return report(500, "Fire did not resume the waiting thread")
				end

				pcall(function()
					secondProxy:Fire()
				end)
				drop(event)
				return report(200, "Passed")
			end,
		},
		{
			id = "many",
			run = function()
				local event = Instance.new("BindableEvent")
				local handlers = {}
				for _ = 1, 16 do
					local function handler() end
					table.insert(handlers, handler)
					event.Event:Connect(handler)
				end

				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end
				if type(list) ~= "table" or #list ~= 16 then
					local found = type(list) == "table" and #list or 0
					drop(event)
					return report(500, `Expected 16 connections but found {found}`)
				end

				local present = {}
				for _, item in list do
					present[item.Function] = true
				end
				for _, handler in handlers do
					if not present[handler] then
						drop(event)
						return report(500, "getconnections did not return every connection")
					end
				end

				drop(event)
				return report(200, "Passed")
			end,
		},
		{
			id = "empty",
			run = function()
				local event = Instance.new("BindableEvent")
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local count = 0
				if type(list) == "table" then
					for _ in list do
						count += 1
					end
				end
				drop(event)
				if type(list) ~= "table" or count ~= 0 then
					return report(500, "getconnections did not return an empty list")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "disconnect-gone",
			run = function()
				local event = Instance.new("BindableEvent")
				local called = false
				local function handler()
					called = true
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Disconnect had no connection to call")
				end

				local discs, disce = pcall(function()
					proxy:Disconnect()
				end)
				if not discs then
					drop(event)
					return report(500, `Errored calling ConnectionProxy:Disconnect() - {disce}`)
				end

				local againOk, again = pcall(getconnections, event.Event)
				local count = 0
				if againOk and type(again) == "table" then
					for _ in again do
						count += 1
					end
				end
				if not againOk or count ~= 0 then
					drop(event)
					return report(500, "Disconnect left the connection on the signal")
				end

				event:Fire()
				task.wait()
				drop(event)
				if called then
					return report(500, "Handler was called after being disconnected")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "refetch",
			run = function()
				local event = Instance.new("BindableEvent")
				local function handler() end
				event.Event:Connect(handler)

				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local againOk, again = pcall(getconnections, event.Event)
				drop(event)
				if not againOk then
					return report(0, `Ambiguous error: {again}`)
				end

				local first = type(list) == "table" and list[1] or nil
				local second = type(again) == "table" and again[1] or nil
				local firstOk = type(first) == "table" or type(first) == "userdata"
				local secondOk = type(second) == "table" or type(second) == "userdata"
				if not firstOk or not secondOk or first.Function ~= handler or second.Function ~= handler then
					return report(500, "A later getconnections did not return the same callback")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "disabled-listed",
			run = function()
				local event = Instance.new("BindableEvent")
				local called = false
				local function handler()
					called = true
				end

				event.Event:Connect(handler)
				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					drop(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local proxy = type(list) == "table" and list[1] or nil
				if type(proxy) ~= "table" and type(proxy) ~= "userdata" then
					drop(event)
					return report(500, "Disable had no connection to call")
				end

				local disabled, err = pcall(function()
					proxy:Disable()
				end)
				if not disabled then
					drop(event)
					return report(500, `Errored calling ConnectionProxy:Disable() - {err}`)
				end

				local againOk, again = pcall(getconnections, event.Event)
				if not againOk then
					drop(event)
					return report(0, `Ambiguous error: {again}`)
				end

				local found
				if type(again) == "table" then
					for _, item in again do
						if item.Function == handler then
							found = item
						end
					end
				end
				if not found then
					drop(event)
					return report(500, "Disable dropped the connection")
				end
				if found.Enabled ~= false then
					drop(event)
					return report(500, "Enabled property not set to false after calling Disable()")
				end

				event:Fire()
				task.wait()
				drop(event)
				if called then
					return report(500, "A disabled connection still received the signal")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "both",
			run = function()
				local event = Instance.new("BindableEvent")
				local function handler() end
				event.Event:Connect(handler)
				local waiter = park(event)

				local ok, list = pcall(getconnections, event.Event)
				if not ok then
					unblock(event)
					return report(0, `Ambiguous error: {list}`)
				end

				local sawCallback = false
				local sawWaiter = false
				if type(list) == "table" then
					for _, item in list do
						if item.Function == handler then
							sawCallback = true
						end
						if item.Thread == waiter then
							sawWaiter = true
						end
					end
				end
				unblock(event)
				if not sawCallback or not sawWaiter then
					return report(500, "getconnections did not list both the callback and the waiting thread")
				end

				return report(200, "Passed")
			end,
		},
		{
			id = "non-signal",
			run = function()
				local event = Instance.new("BindableEvent")
				local acceptedInstance = pcall(getconnections, event)
				local acceptedMissing = pcall(getconnections)
				drop(event)
				if acceptedInstance or acceptedMissing then
					return report(500, "getconnections accepted a value that is not a signal")
				end

				return report(200, "Passed")
			end,
		},
	},
}
