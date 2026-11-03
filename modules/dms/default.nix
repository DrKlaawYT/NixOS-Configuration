{ lib, ... }:

{
  xdg.configFile = {
    "DankMaterialShell/settings.json".source = ./config/settings.json;
    "DankMaterialShell/plugin_settings.json".source = ./config/plugin_settings.json;
  };
}

