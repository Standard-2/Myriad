local cascade, _types = require("@packages/cascade"), require("@packages/cascade/types")

return function(name: string, tab: _types.Tab, titledRow: _types.Row, app: _types.App)
	--// Imports
	local views = require("@self/views")
	local config = require("@config")
	local keybind = require("@modules/keybind")
	local debugLogger = require("@modules/debugLogger")
	local uploadResult = require("@modules/uploadResult")
	local platform = require("@modules/platform")
	local stopwatch = require("@modules/stopwatch")
	local fallbackResult = require("@self/result")
	local moduleFactories = {
		Services = require("@self/services"),
		Executor = require("@self/executor"),
		Leaks = require("@self/leaks"),
		Escapes = require("@self/escapes"),
	}

	--// Variables
	local currentTask = nil
	local currentLogger = nil
	local uploadPayload = nil
	local testResults = nil
	local testingState = nil
	local builtViews = {}

	local testConfig = {
		checkpointDelay = 0,
		testTimeout = 5,
		excludedTests = "",
		includedTests = "",
		writeDebugLogs = config.logging.debugLogs.Value,
	}

	local function buildChecks()
		local checks = {}

		for moduleName, factory in pairs(moduleFactories) do
			local success, moduleChecks = pcall(factory)

			if success and type(moduleChecks) == "table" then
				for _, check in ipairs(moduleChecks) do
					check.module = moduleName
					table.insert(checks, check)
				end
			else
				table.insert(checks, {
					id = `module.{moduleName}.load`,
					name = `{moduleName} module loaded`,
					category = "Module Loading",
					module = moduleName,
					run = function()
						return fallbackResult.ambiguous("Module failed to build checks", tostring(moduleChecks))
					end,
				})
			end
		end

		return checks
	end

	local function parseFilter(value)
		local filter = {}
		local hasFilter = false

		if value and value ~= "" then
			for _, item in ipairs(string.split(value, ",")) do
				local cleaned = item:gsub("^%s*(.-)%s*$", "%1")
				if cleaned ~= "" then
					filter[string.lower(cleaned)] = true
					hasFilter = true
				end
			end
		end

		return filter, hasFilter
	end

	local function checkMatchesFilter(check, filter)
		return filter[string.lower(check.id or "")]
			or filter[string.lower(check.name or "")]
			or filter[string.lower(check.module or "")]
			or filter[string.lower(check.category or "")]
	end

	local function filterChecks(checks, logger)
		local exclusions = parseFilter(testConfig.excludedTests)
		local inclusions, hasInclusions = parseFilter(testConfig.includedTests)
		local filtered = {}
		local excludedCount = 0

		for _, check in ipairs(checks) do
			if checkMatchesFilter(check, exclusions) then
				excludedCount += 1
				logger:write(`Skipped vulnerability check: {check.id}, reason: excluded`)
				continue
			end

			if hasInclusions and not checkMatchesFilter(check, inclusions) then
				excludedCount += 1
				logger:write(`Skipped vulnerability check: {check.id}, reason: not included`)
				continue
			end

			table.insert(filtered, check)
		end

		return filtered, excludedCount
	end

	local function runCheck(check)
		local success, checkResult
		local done = false
		local elapsedOf = stopwatch.start()

		local thread = task.spawn(function()
			success, checkResult = pcall(check.run)
			done = true
		end)

		while not done and elapsedOf() < testConfig.testTimeout do
			task.wait(0.061)
		end

		if not done then
			task.cancel(thread)
			return fallbackResult.ambiguous(`Timed out after {testConfig.testTimeout}s`), elapsedOf()
		end

		if not success then
			return fallbackResult.ambiguous("Check errored", tostring(checkResult)), elapsedOf()
		end

		if type(checkResult) ~= "table" or type(checkResult.status) ~= "number" then
			return fallbackResult.ambiguous("Check returned an invalid result"), elapsedOf()
		end

		return checkResult, elapsedOf()
	end

	local function runTests()
		if currentTask then
			if currentLogger then
				currentLogger:finish("Vulnerability test cancelled by a new run")
			end

			task.cancel(currentTask)
		end

		currentTask = task.spawn(function()
			local logger = debugLogger.new(testConfig.writeDebugLogs)
			currentLogger = logger
			logger:start()
			logger:write("User started vulnerability test")

			tab.Selected = true
			logger:write("Selected vulnerability tab")

			if testingState then
				logger:write("Initializing testing state")
				testingState.Visible = true
				testingState.Passed = 0
				testingState.Failed = 0
				testingState.CurrentTest = "Initializing..."
				testingState.NextTest = "None"
				testingState.TotalElapsed = 0
				testingState.CheckElapsed = 0
			end

			uploadPayload = nil
			if testResults then
				logger:write("Hiding previous results")
				testResults.Visible = false
			end

			local targetY = 0
			if testingState and testingState.__container then
				targetY = testingState.__container.AbsolutePosition.Y
			elseif testResults and testResults.__container then
				targetY = testResults.__container.AbsolutePosition.Y
			end

			game:GetService("TweenService")
				:Create(
					tab.Structures.Page.__instance,
					TweenInfo.new(1, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
					{
						CanvasPosition = Vector2.new(
							0,
							targetY
								- tab.Structures.Page.__instance.AbsolutePosition.Y
								+ tab.Structures.Page.__instance.CanvasPosition.Y
						),
					}
				)
				:Play()

			local total = stopwatch.start()
			local totals = { checked = 0, secured = 0, vulnerable = 0, ambiguous = 0 }
			local results = {}
			local builtChecks = buildChecks()
			logger:write(`Built {#builtChecks} vulnerability checks`)
			local checks, excludedCount = filterChecks(builtChecks, logger)
			logger:write(`Selected {#checks} vulnerability checks, excluded {excludedCount}`)

			for i, check in ipairs(checks) do
				local nextCheck = checks[i + 1]
				logger:write(`Running vulnerability check: {check.id}, next check: {nextCheck and nextCheck.id or "None"}`)

				if testingState then
					testingState.CurrentTest = check.name
					testingState.NextTest = nextCheck and nextCheck.name or "None"
				end

				local checkResult, elapsed = runCheck(check)
				logger:write(`Ran vulnerability check: {check.id}, result: {checkResult.status}, message: {checkResult.message}, elapsed: {elapsed}s`)

				totals.checked += 1
				if checkResult.status == 200 or checkResult.status == 201 then
					totals.secured += 1
				elseif checkResult.status == 400 then
					totals.vulnerable += 1
				else
					totals.ambiguous += 1
				end

				table.insert(results, {
					id = check.id,
					name = check.name,
					module = check.module,
					category = check.category,
					status = checkResult.status,
					message = checkResult.message,
					details = checkResult.details,
					elapsedTestTime = elapsed,
				})

				if testingState then
					testingState.Passed = totals.secured
					testingState.Failed = totals.vulnerable
					testingState.TotalElapsed = total()
					testingState.CheckElapsed = elapsed
				end

				if testConfig.checkpointDelay > 0 then
					task.wait(testConfig.checkpointDelay)
				end
			end

			if testingState then
				logger:write("Finished running vulnerability checks")
				testingState.Visible = false
			end

			local endTime = math.floor(total() * 10 ^ 2 + 0.5) / 10 ^ 2
			local rate = totals.checked > 0 and math.round((totals.secured / totals.checked) * 100) or 0
			
			local ok, name, ver = pcall(identifyexecutor or function() end)
			local executor = (ok and name) or "Unidentified Executor"
			local version = (ok and ver) or "Unidentified Version"

			logger:write(`Finished vulnerability test. Took: {endTime}s, executor: {executor or "Unknown"}, version: {version or "Unknown"}, checked: {totals.checked}, secured: {totals.secured}, vulnerable: {totals.vulnerable}, ambiguous: {totals.ambiguous}`)

			local groups = {}
			local groupIndex = {}
			for _, result in ipairs(results) do
				local group = groupIndex[result.category]
				if not group then
					logger:write(`Rendering result category: {result.category}`)
					group = {
						name = result.category,
						entries = {},
					}
					groupIndex[result.category] = group
					table.insert(groups, group)
				end

				local message = tostring(result.message or "")
				if type(result.details) == "string" and result.details ~= "" then
					message ..= ` ({result.details})`
				end

				table.insert(group.entries, {
					name = result.name,
					status = result.status,
					message = message,
					elapsed = result.elapsedTestTime,
				})
			end

			local resultsData = {
				checked = totals.checked,
				secured = totals.secured,
				vulnerable = totals.vulnerable,
				ambiguous = totals.ambiguous,
				excludedCount = excludedCount,
				results = results,
			}

			local metadata = {
				executor = executor or "Unknown",
				executorVersion = tostring(version or "Unknown"),
				platform = platform(),
				rating = rate,
				testTime = endTime,
				generated = DateTime.now():ToIsoDate(),
				excludedCount = excludedCount,
			}
			if type(_P) == "table" then
				metadata.testBuildMetadata = {
					genDate = _P.genDate,
					cfg = _P.cfg,
					vers = _P.vers,
				}
			end

			uploadPayload = {
				type = "v",
				metadata = metadata,
				results = resultsData,
			}

			if testResults then
				logger:write("Showing test results")
				testResults.Report = {
					summary = {
						took = endTime,
						executor = executor or "Unknown",
						version = version or "N/A",
						tested = totals.checked,
						passed = totals.secured,
						failed = totals.vulnerable,
						ambiguous = totals.ambiguous,
						excluded = excludedCount,
						rate = rate,
						passedLabel = "secured",
						failedLabel = "vulnerable",
						ambiguousLabel = "ambiguous",
					},
					groups = groups,
				}
				testResults.Visible = true

				task.defer(function()
					local resultsY = testResults.__container.AbsolutePosition.Y
					game:GetService("TweenService")
						:Create(
							tab.Structures.Page.__instance,
							TweenInfo.new(0.6, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
							{
								CanvasPosition = Vector2.new(
									0,
									resultsY
										- tab.Structures.Page.__instance.AbsolutePosition.Y
										+ tab.Structures.Page.__instance.CanvasPosition.Y
								),
							}
						)
						:Play()
				end)
			end

			logger:finish("Vulnerability test complete")
			if logger.path and not logger.writeFailure then
				app:Notification({
					App = "MYRIAD",
					Title = "Debug log finalized",
					Subtitle = `Saved to {logger:getWorkspacePath()}`,
					Icon = cascade.Symbols.docText,
				})
			end
			currentLogger = nil
		end)
	end

	--// UI
	do -- Test Options
		local form = tab:PageSection({ Title = "Test Options", Subtitle = "Configure the tests" }):Form()

		titledRow(form, "Options"):Right():Button({
			Label = "Configure",
			State = "Secondary",
			Pushed = function()
				builtViews.Settings.Selected = true
			end,
		})
	end

	do -- Output
		-- Output section
		do
			local section = tab:PageSection({ Title = "Output", Subtitle = "View the results of the tests" })

			-- Form 1
			do
				local form = section:Form()

				titledRow(form, "Run Test"):Right():Button({
					Label = "Run",
					Pushed = runTests,
				})

				-- Keybind
				do
					local keybindRow = form:Row()

					local keybindField = keybindRow:Right():KeystrokeField({
						Keys = config.keybinds.runVulnerabilityTest.Value,
						ValueChanged = function(_self, newKeys)
							config.keybinds.runVulnerabilityTest.Value = newKeys
						end,
					})

					config.keybinds.runVulnerabilityTest.Changed:Connect(function(newKeys)
						keybindField.Keys = newKeys
					end)

					keybind
						.new(config.keybinds.runVulnerabilityTest, { sink = true })
						:Connect(function(inputComplete: boolean)
							if not inputComplete then
								return
							end

							coroutine.wrap(runTests)()
						end)
				end
			end

		end

		testingState = tab:TestingState({
			Visible = false,
			Passed = 0,
			Failed = 0,
			CurrentTest = "Initializing....",
			NextTest = "None",
		})

		testResults = tab:TestResults({
			Kind = "vulnerabilities",
			Visible = false,
			Uploaded = function()
				if not uploadPayload then
					app:Notification({
						App = "MYRIAD",
						Title = "There is no output.",
						Icon = cascade.Symbols.exclamationmarkTriangle,
					})
					return
				end

				local result = uploadResult(uploadPayload)
				if result.ok then
					if setclipboard or toclipboard then
						(setclipboard or toclipboard)(result.url)
					end
					app:Notification({
						App = "Uploaded results",
						Title = "Copied to clipboard",
						Subtitle = result.url,
						Icon = cascade.Symbols.link,
					})
				else
					app:Notification({
						App = "MYRIAD",
						Title = "Upload failed",
						Subtitle = result.error,
						Icon = cascade.Symbols.exclamationmarkTriangle,
					})
				end
			end,
			Copied = function(text)
				if text == "" then
					app:Notification({
						App = "MYRIAD",
						Title = "There is no output.",
						Icon = cascade.Symbols.exclamationmarkTriangle,
					})
					return
				end

				if setclipboard or toclipboard then
					(setclipboard or toclipboard)(text)
					app:Notification({
						App = "MYRIAD",
						Title = "Copied results",
						Subtitle = "Results copied to clipboard.",
						Icon = cascade.Symbols.link,
					})
				else
					app:Notification({
						App = "MYRIAD",
						Title = "Failed to copy results",
						Icon = cascade.Symbols.exclamationmarkTriangle,
					})
				end
			end,
		})
	end

	do -- Subtabs
		for viewName, viewSettings in views do
			local viewTab = tab:Tab({
				Title = viewName,
				Icon = viewSettings.Icon,
			})

			builtViews[viewName] = viewTab
			viewSettings.Init(name, viewTab, titledRow, app, testConfig)
		end
	end

	return { passed = 0, failed = 0 }
end
