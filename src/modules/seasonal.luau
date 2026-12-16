local seasonal = {}

function seasonal.register(cascade)
	local function gradient(fromHex: string, toHex: string): ColorSequence
		return ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromHex(fromHex)),
			ColorSequenceKeypoint.new(1, Color3.fromHex(toHex)),
		})
	end

	cascade.Accents.Winter = {
		_id = "Winter",
		Dark = {
			Text = {
				Primary = Color3.fromHex("#F4F8FC"),
				Secondary = Color3.fromHex("#C5D4E4"),
				Tertiary = Color3.fromHex("#93A8BE"),
				PrimaryAccent = Color3.fromHex("#8FCBFF"),
			},
			Controls = {
				Background = Color3.fromHex("#0C1520"),
				View = Color3.fromHex("#152033"),
				ViewBorder = Color3.fromHex("#D6E6F5"),
				Sidebar = Color3.fromHex("#101A28"),
				Titlebar = Color3.fromHex("#1A2740"),
				ScrollBar = Color3.fromHex("#9EC9E8"),
				Selection = Color3.fromHex("#3E8FC8"),
				SelectionStroke = Color3.fromHex("#3E8FC8"),
				SelectionFocused = Color3.fromHex("#6ABAEA"),
				SwitchAccent = Color3.fromHex("#7EC8E8"),
				WindowControlStroke = Color3.fromHex("#D6E6F5"),
				Separator = {
					Background = Color3.fromHex("#080E16"),
					Shadow = Color3.fromHex("#D6E6F5"),
				},
				Toggle = {
					Knob = Color3.fromHex("#F4F8FC"),
					SwitchOff = Color3.fromHex("#1A2838"),
					SwitchOn = Color3.fromHex("#3D9AD4"),
				},
				Slider = {
					Track = Color3.fromHex("#101A28"),
					Thumb = Color3.fromHex("#F4F8FC"),
				},
				Button = {
					FillPrimary = gradient("#4A9AD4", "#1E5F96"),
					FillSecondary = gradient("#24344A", "#1A2838"),
				},
				Stepper = {
					Background = Color3.fromHex("#1C2C42"),
					Separator = Color3.fromHex("#D6E6F5"),
				},
				RadioButtonGroup = {
					Background = Color3.fromHex("#1C2C42"),
					Stroke = Color3.fromHex("#D6E6F5"),
					Dropshadow = {
						Color = Color3.fromHex("#3E8FC8"),
					},
				},
				MenuButton = {
					IndicatorBackground = Color3.fromHex("#D6E6F5"),
					MenuBackground = Color3.fromHex("#172436"),
				},
			},
		},
		Light = {
			Text = {
				Primary = Color3.fromHex("#1A2A3C"),
				Secondary = Color3.fromHex("#3E556C"),
				Tertiary = Color3.fromHex("#6A8196"),
				PrimaryAccent = Color3.fromHex("#1A6FB0"),
			},
			Controls = {
				Background = Color3.fromHex("#F3F7FB"),
				View = Color3.fromHex("#F8FBFE"),
				ViewBorder = Color3.fromHex("#1E3A5C"),
				Sidebar = Color3.fromHex("#E4EEF6"),
				Titlebar = Color3.fromHex("#EAF1F8"),
				ScrollBar = Color3.fromHex("#1E3A5C"),
				Selection = Color3.fromHex("#1A6FB0"),
				SelectionStroke = Color3.fromHex("#1A6FB0"),
				SelectionFocused = Color3.fromHex("#14598F"),
				SwitchAccent = Color3.fromHex("#1A6FB0"),
				WindowControlStroke = Color3.fromHex("#1E3A5C"),
				Separator = {
					Background = Color3.fromHex("#1E3A5C"),
					Shadow = Color3.fromHex("#F8FBFE"),
				},
				Toggle = {
					Knob = Color3.fromHex("#FFFFFF"),
					SwitchOff = Color3.fromHex("#C9D6E3"),
					SwitchOn = Color3.fromHex("#1A6FB0"),
				},
				Slider = {
					Track = Color3.fromHex("#D5E2EE"),
					Thumb = Color3.fromHex("#FFFFFF"),
				},
				Button = {
					FillPrimary = gradient("#2E86C4", "#165A8C"),
					FillSecondary = gradient("#F8FBFE", "#E7F1F8"),
				},
				Stepper = {
					Background = Color3.fromHex("#F8FBFE"),
					Separator = Color3.fromHex("#1E3A5C"),
				},
				RadioButtonGroup = {
					Background = Color3.fromHex("#F8FBFE"),
					Stroke = Color3.fromHex("#1E3A5C"),
					Dropshadow = {
						Color = Color3.fromHex("#1A6FB0"),
					},
				},
				MenuButton = {
					IndicatorBackground = Color3.fromHex("#1A6FB0"),
					MenuBackground = Color3.fromHex("#F7FBFE"),
				},
			},
		},
	}

	cascade.Accents.Spooky = {
		_id = "Spooky",
		Dark = {
			Text = {
				Primary = Color3.fromHex("#F6F0E6"),
				Secondary = Color3.fromHex("#D2C4B0"),
				Tertiary = Color3.fromHex("#A89480"),
				PrimaryAccent = Color3.fromHex("#C08BFF"),
			},
			Controls = {
				Background = Color3.fromHex("#120E16"),
				View = Color3.fromHex("#1C1524"),
				ViewBorder = Color3.fromHex("#E8953A"),
				Sidebar = Color3.fromHex("#160F1C"),
				Titlebar = Color3.fromHex("#24182E"),
				ScrollBar = Color3.fromHex("#E8953A"),
				Selection = Color3.fromHex("#E07A1F"),
				SelectionStroke = Color3.fromHex("#E07A1F"),
				SelectionFocused = Color3.fromHex("#F09A3A"),
				SwitchAccent = Color3.fromHex("#B388FF"),
				WindowControlStroke = Color3.fromHex("#E8953A"),
				Separator = {
					Background = Color3.fromHex("#0C0810"),
					Shadow = Color3.fromHex("#E8953A"),
				},
				Toggle = {
					Knob = Color3.fromHex("#F6F0E6"),
					SwitchOff = Color3.fromHex("#2A2030"),
					SwitchOn = Color3.fromHex("#6FCB45"),
				},
				Slider = {
					Track = Color3.fromHex("#160F1C"),
					Thumb = Color3.fromHex("#F6F0E6"),
				},
				Button = {
					FillPrimary = gradient("#E07A1F", "#A84E10"),
					FillSecondary = gradient("#3A2848", "#2A1C36"),
				},
				Stepper = {
					Background = Color3.fromHex("#2C2038"),
					Separator = Color3.fromHex("#E8953A"),
				},
				RadioButtonGroup = {
					Background = Color3.fromHex("#2C2038"),
					Stroke = Color3.fromHex("#E8953A"),
					Dropshadow = {
						Color = Color3.fromHex("#E07A1F"),
					},
				},
				MenuButton = {
					IndicatorBackground = Color3.fromHex("#E8953A"),
					MenuBackground = Color3.fromHex("#22182C"),
				},
			},
		},
		Light = {
			Text = {
				Primary = Color3.fromHex("#2A1C32"),
				Secondary = Color3.fromHex("#5A4560"),
				Tertiary = Color3.fromHex("#7A6880"),
				PrimaryAccent = Color3.fromHex("#7A3EAE"),
			},
			Controls = {
				Background = Color3.fromHex("#F6F0E4"),
				View = Color3.fromHex("#FFF9F0"),
				ViewBorder = Color3.fromHex("#3A2450"),
				Sidebar = Color3.fromHex("#EDE4F2"),
				Titlebar = Color3.fromHex("#F3E6D4"),
				ScrollBar = Color3.fromHex("#3A2450"),
				Selection = Color3.fromHex("#C45A12"),
				SelectionStroke = Color3.fromHex("#C45A12"),
				SelectionFocused = Color3.fromHex("#8E3E08"),
				SwitchAccent = Color3.fromHex("#7A3EAE"),
				WindowControlStroke = Color3.fromHex("#3A2450"),
				Separator = {
					Background = Color3.fromHex("#3A2450"),
					Shadow = Color3.fromHex("#FFF9F0"),
				},
				Toggle = {
					Knob = Color3.fromHex("#FFFFFF"),
					SwitchOff = Color3.fromHex("#DDD2C4"),
					SwitchOn = Color3.fromHex("#4E8C28"),
				},
				Slider = {
					Track = Color3.fromHex("#E6D9C8"),
					Thumb = Color3.fromHex("#FFFFFF"),
				},
				Button = {
					FillPrimary = gradient("#D46A20", "#9A4010"),
					FillSecondary = gradient("#FFF9F0", "#EFE4F4"),
				},
				Stepper = {
					Background = Color3.fromHex("#FFF9F0"),
					Separator = Color3.fromHex("#3A2450"),
				},
				RadioButtonGroup = {
					Background = Color3.fromHex("#FFF9F0"),
					Stroke = Color3.fromHex("#3A2450"),
					Dropshadow = {
						Color = Color3.fromHex("#C45A12"),
					},
				},
				MenuButton = {
					IndicatorBackground = Color3.fromHex("#7A3EAE"),
					MenuBackground = Color3.fromHex("#FFF8F0"),
				},
			},
		},
	}
end

function seasonal.forMonth(cascade)
	local month = DateTime.now():ToLocalTime().Month
	if month == 10 then
		return cascade.Accents.Spooky
	end
	if month == 12 then
		return cascade.Accents.Winter
	end
	return nil
end

return seasonal
