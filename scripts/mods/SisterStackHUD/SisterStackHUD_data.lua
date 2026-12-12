local mod = get_mod("SisterStackHUD")

return {
	name = mod:localize("mod_name"),
	description = mod:localize("mod_description"),
	is_togglable = true,
	options = {
		widgets = {
			{ setting_id = "show_zero", type = "checkbox", default_value = true },
			{ setting_id = "show_bar", type = "checkbox", default_value = true },
			{ setting_id = "pulse_full", type = "checkbox", default_value = true },
			{ setting_id = "offset_x", type = "numeric", default_value = 0, range = { -800, 800 } },
			{ setting_id = "offset_y", type = "numeric", default_value = 81, range = { -400, 400 } },
			{ setting_id = "number_offset_x", type = "numeric", default_value = 0, range = { -800, 800 } },
			{ setting_id = "number_offset_y", type = "numeric", default_value = 0, range = { -400, 400 } },
			{ setting_id = "bar_offset_x", type = "numeric", default_value = 0, range = { -800, 800 } },
			{ setting_id = "bar_offset_y", type = "numeric", default_value = 0, range = { -400, 400 } },
			{ setting_id = "font_size", type = "numeric", default_value = 28, range = { 28, 72 } },
			{ setting_id = "scale", type = "numeric", default_value = 100, range = { 25, 250 } },
			{ setting_id = "opacity", type = "numeric", default_value = 100, range = { 20, 100 } },
		},
	},
}
