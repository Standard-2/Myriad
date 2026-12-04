--!nocheck
--!nolint

return {
	global = "getcallingscript",
	dependencies = {
		globals = {
			"checkcaller",
			"hookmetamethod",
		},
	},
	cases = {
		{
			id = "executor call",
			run = function(self)
				local original
				original = hookmetamethod(game, "__index", function(self, index)
					if not checkcaller() then
						local caller = getcallingscript()

						hookmetamethod(game, "__index", original)
					end

					return original(self, index)
				end) -- https://docs.sunc.su/Scripts/getcallingscript/#example

				if getcallingscript() then
					return {
						status = 500,
						message = "Executor call assumed to be a game call",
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
