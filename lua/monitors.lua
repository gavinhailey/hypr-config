local defaults = require("lua.defaults")

hl.monitor({ output = defaults.primary_monitor, mode = "highrr", position = "0x0", scale = 1 })
hl.monitor({ output = defaults.secondary_monitor, mode = "highres", position = "2560x-300", scale = 1, transform = 3 })
