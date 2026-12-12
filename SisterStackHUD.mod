return {
	run = function()
		fassert(rawget(_G, "new_mod"), "`SisterStackHUD` encountered an error loading the Darktide Mod Framework.")

		new_mod("SisterStackHUD", {
			mod_script       = "SisterStackHUD/scripts/mods/SisterStackHUD/SisterStackHUD",
			mod_data         = "SisterStackHUD/scripts/mods/SisterStackHUD/SisterStackHUD_data",
			mod_localization = "SisterStackHUD/scripts/mods/SisterStackHUD/SisterStackHUD_localization",
		})
	end,
	packages = {},
}
