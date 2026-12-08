local settings_file = "mod_settings.json"
local settings = json.load_string(fs.read(settings_file))
if type(settings) ~= "table" then
    settings = {}
end

local enabled = settings.enabled == true
local intensity = type(settings.intensity) == "number" and settings.intensity or 0.5

uevr.lua.set_config_menu("My VR Mod", function()
    local enabled_changed, new_enabled = imgui.checkbox("Enable feature", enabled)
    local intensity_changed, new_intensity = imgui.slider_float("Intensity", intensity, 0.0, 1.0, "%.2f")

    if enabled_changed or intensity_changed then
        enabled = new_enabled
        intensity = new_intensity
        json.dump_file(settings_file, { enabled = enabled, intensity = intensity }, 4)
    end
end)
