local mod = get_mod("SisterStackHUD")

mod.tracker = mod:io_dofile("SisterStackHUD/scripts/mods/SisterStackHUD/stack_tracker")
mod.settings_revision = 0

local function refresh_settings()
    mod.settings = {
        show_zero = mod:get("show_zero") ~= false,
        offset_x = mod:get("offset_x") or 0,
        offset_y = mod:get("offset_y") or 81,
        number_offset_x = mod:get("number_offset_x") or 0,
        number_offset_y = mod:get("number_offset_y") or 0,
        bar_offset_x = mod:get("bar_offset_x") or 0,
        bar_offset_y = mod:get("bar_offset_y") or 0,
        font_size = mod:get("font_size") or 28,
        scale = math.max(25, math.min(250, mod:get("scale") or 100)) / 100,
        opacity = (mod:get("opacity") or 100) / 100,
        show_bar = mod:get("show_bar") ~= false,
        pulse_full = mod:get("pulse_full") ~= false,
    }
    mod.settings_revision = mod.settings_revision + 1
end

mod.on_setting_changed = refresh_settings
mod.on_all_mods_loaded = refresh_settings
refresh_settings()

mod:register_hud_element({
    class_name = "HudElementSisterStackHUD",
    filename = "SisterStackHUD/scripts/mods/SisterStackHUD/hud_element_sister_stack",
    visibility_groups = { "alive" },
    use_hud_scale = true,
    use_retained_mode = false,
})
