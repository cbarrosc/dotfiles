local wezterm = require("wezterm")

-- Función para elegir el tema según el modo (Dark/Light)
function scheme_for_appearance(appearance)
  if appearance:find("Dark") then
    return "Catppuccin Mocha" -- Tema oscuro
  else
    return "Catppuccin Latte" -- Tema claro
  end
end

-- Configuración de WezTerm
local config = wezterm.config_builder()

-- Aplica el esquema de colores dinámico basado en la apariencia del sistema
config.color_scheme = scheme_for_appearance(wezterm.gui.get_appearance())

-- Mantiene tu configuración actual
config.font = wezterm.font("MesloLGS Nerd Font")
config.font_size = 19
config.enable_tab_bar = true
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.75
config.macos_window_background_blur = 8

-- Atajo de teclado para escribir "~" con Option + ñ en macOS
config.keys = {
  {
    key = "ñ",
    mods = "OPT",
    action = wezterm.action.SendString("~"),
  },
}

-- Retorna la configuración final
return config
