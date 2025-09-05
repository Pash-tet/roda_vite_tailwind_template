require "config"

Config.environment = Env.to_s
Config.load_and_set_settings(Config.setting_files("#{APP_ROOT}/config/", Env.to_s))
