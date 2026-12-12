local mod = get_mod("SisterStackHUD")
require("scripts/ui/hud/elements/hud_element_base")
local UIWidget = require("scripts/managers/ui/ui_widget")
local UIWorkspaceSettings = require("scripts/settings/ui/ui_workspace_settings")

local HudElementSisterStackHUD = class("HudElementSisterStackHUD", "HudElementBase")
local SEGMENTS = 25
local SAMPLE_INTERVAL = 0.05

local function can_show_in_game_mode()
    local game_mode = Managers.state and Managers.state.game_mode
    local mode_name = game_mode and game_mode:game_mode_name()
    -- The hub also has an alive player with talents. Hide there,
    -- and hide while the game-mode manager is unavailable during transitions.
    return mode_name ~= nil and mode_name ~= "hub"
end

local function text_pass(id, text, font_size, y, height, color)
    return {
        pass_type = "text", value_id = id, style_id = id, value = text,
        style = {
            font_type = "proxima_nova_bold", font_size = font_size,
            text_horizontal_alignment = "center", text_vertical_alignment = "center",
            text_color = color, size = { 300, height }, offset = { 0, y, 3 },
        },
    }
end

local function definitions()
    local passes = {
        text_pass("counter", "", 28, 2, 76, { 255, 235, 245, 255 }),
    }
    for i = 1, SEGMENTS do
        passes[#passes + 1] = {
            pass_type = "rect", style_id = "segment_" .. i,
            style = { color = { 100, 60, 70, 80 }, size = { 8, 6 }, offset = { 26 + (i - 1) * 10, 84, 2 } },
        }
    end
    return {
        scenegraph_definition = {
            screen = UIWorkspaceSettings.screen,
            panel = {
                parent = "screen", horizontal_alignment = "center", vertical_alignment = "center",
                size = { 300, 100 }, position = { 0, 81, 20 },
            },
        },
        widget_definitions = { indicator = UIWidget.create_definition(passes, "panel") },
    }
end

HudElementSisterStackHUD.init = function(self, parent, draw_layer, start_scale)
    self._sample_elapsed = SAMPLE_INTERVAL
    self._state = mod.tracker.clear({})
    self._settings_revision = -1
    self._local_unit = nil
    self._visible = false
    HudElementSisterStackHUD.super.init(self, parent, draw_layer, start_scale, definitions())
    self._widgets_by_name.indicator.content.visible = false
end

HudElementSisterStackHUD._sample = function(self, player)
    local state = self._state
    local unit = player and player.player_unit
    if not unit or not Unit.alive(unit) then
        mod.tracker.clear(state)
        return
    end
    local profile = player:profile()
    if not mod.tracker.is_eligible(profile) then
        mod.tracker.clear(state)
        return
    end
    local buff_extension = ScriptUnit.has_extension(unit, "buff_system")
    if not buff_extension then
        mod.tracker.clear(state)
        return
    end
    mod.tracker.read(buff_extension:buffs(), state)

end

HudElementSisterStackHUD.update = function(self, dt, t, ui_renderer, render_settings, input_service)
    local settings = mod.settings
    local widget = self._widgets_by_name.indicator
    if self._settings_revision ~= mod.settings_revision then
        self._settings_revision = mod.settings_revision
        self:set_scenegraph_position("panel", settings.offset_x, settings.offset_y)
        local scale = settings.scale
        self:_set_scenegraph_size("panel", 300 * scale, 100 * scale)
        local styles = widget.style
        styles.counter.size[1], styles.counter.size[2] = 300 * scale, 76 * scale
        styles.counter.offset[1] = settings.number_offset_x
        styles.counter.offset[2] = 2 * scale + settings.number_offset_y
        styles.counter.font_size = settings.font_size * scale
        for i = 1, SEGMENTS do
            local style = styles["segment_" .. i]
            style.size[1], style.size[2] = 8 * scale, 6 * scale
            style.offset[1] = (26 + (i - 1) * 10) * scale + settings.bar_offset_x
            style.offset[2] = 84 * scale + settings.bar_offset_y
        end
        self._sample_elapsed = SAMPLE_INTERVAL
    end
    HudElementSisterStackHUD.super.update(self, dt, t, ui_renderer, render_settings, input_service)

    if not mod:is_enabled() or not can_show_in_game_mode() then
        self._visible = false
        widget.content.visible = false
        mod.tracker.clear(self._state)
        self._sample_elapsed = SAMPLE_INTERVAL
        return
    end

    local player_manager = Managers.player
    local player = player_manager and player_manager:local_player_safe(1)
    local unit = player and player.player_unit
    if unit ~= self._local_unit then
        self._local_unit = unit
        self._sample_elapsed = SAMPLE_INTERVAL
        mod.tracker.clear(self._state)
    end
    self._sample_elapsed = self._sample_elapsed + dt
    if self._sample_elapsed >= SAMPLE_INTERVAL then
        self._sample_elapsed = 0
        self:_sample(player)
    end

    local state = self._state
    self._visible = state.available and (settings.show_zero or state.count > 0)
    widget.content.visible = self._visible
    if not self._visible then return end

    local full = state.full
    widget.content.counter = string.format("%d / %d", state.count, state.max)
    widget.alpha_multiplier = settings.opacity
    local r, g, b = 145, 220, 255
    if full then r, g, b = 255, 205, 80 end
    local alpha = full and settings.pulse_full and math.floor(225 + 30 * math.sin(t * 5)) or 255
    local counter_color = widget.style.counter.text_color
    counter_color[1], counter_color[2], counter_color[3], counter_color[4] = alpha, r, g, b
    for i = 1, SEGMENTS do
        local style = widget.style["segment_" .. i]
        style.visible = settings.show_bar
        local color = style.color
        if i <= state.count / state.max * SEGMENTS then
            color[1], color[2], color[3], color[4] = 255, r, g, b
        else
            color[1], color[2], color[3], color[4] = 160, 55, 65, 75
        end
    end
end

HudElementSisterStackHUD.draw = function(self, dt, t, ui_renderer, render_settings, input_service)
    if self._visible and mod:is_enabled() and can_show_in_game_mode() then
        HudElementSisterStackHUD.super.draw(self, dt, t, ui_renderer, render_settings, input_service)
    end
end

return HudElementSisterStackHUD
