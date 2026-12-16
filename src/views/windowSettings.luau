local cascade, _types = require("@packages/cascade"), require("@packages/cascade/types")

return function(_, app: _types.App, window: _types.Window, root: _types.BaseComponent)
	--// Imports
	local config = require("@config")
	local keybind = require("@modules/keybind")
	local seasonal = require("@modules/seasonal")
	local snowfall = require("@modules/snowfall")

	--// Privates
	local function titledRow(parent: any, title: string, subtitle: string?)
		local row = parent:Row({
			SearchIndex = title,
		})

		row:Left():TitleStack({
			Title = title,
			Subtitle = subtitle,
		})

		return row
	end

	--// UI
	keybind.new(config.keybinds.toggleMenu, { sink = true }):Connect(function(inputComplete: boolean)
		if not inputComplete then
			return
		end

		window.Minimized = not window.Minimized
	end)

	do -- Appearance
		local form = root:PageSection({ Title = "Appearance" }):Form()
		local applySnow = snowfall(app, window)

		do -- Appearance
			local row = titledRow(form, "Appearance", "Customize the application appearance.")

			row:Right():RadioButtonGroup({
				Options = { "Dark", "Light" },
				Value = app.Theme._id == "Dark" and 1,
				ValueChanged = function(self, value: number)
					app.Theme = cascade.Themes[self.Options[value]]
					applySnow()
				end,
			})
		end

		do -- Color
			local row = titledRow(form, "Color", "Customize the application color.")

			seasonal.register(cascade)

			local flattenedAccents = {}
			for accent, _ in pairs(cascade.Accents) do
				table.insert(flattenedAccents, accent)
			end

			local accentValue = table.find(flattenedAccents, (app.Accent and app.Accent._id) or "Graphite")

			row:Right():PopUpButton({
				Value = accentValue,
				Options = flattenedAccents,
				ValueChanged = function(self, value: number)
					app.Accent = cascade.Accents[self.Options[value]]
					applySnow()
				end,
			})

			applySnow()
		end
	end

	do -- Input
		local form = root:PageSection({ Title = "Input" }):Form()

		do -- Minimize shortcut
			local row = titledRow(form, "Minimize shortcut")

			local keybindField = row:Right():KeystrokeField({
				Keys = config.keybinds.toggleMenu.Value,
				ValueChanged = function(_self, newKeys)
					config.keybinds.toggleMenu.Value = newKeys
				end,
			})

			config.keybinds.toggleMenu.Changed:Connect(function(newKeys)
				keybindField.Keys = newKeys
			end)
		end
	end

	do -- Effects
		local form = root:PageSection({
			Title = "Effects",
			Subtitle = "These effects may be resource intensive across different systems.",
		}):Form()

		do -- UI Blur
			local row = titledRow(form, "Background blur", "Enables a UI background blur effect on the window.")

			row:Right():Toggle({
				Value = window.UIBlur,
				ValueChanged = function(self, value: boolean)
					window.UIBlur = value
				end,
			})
		end
	end
end
