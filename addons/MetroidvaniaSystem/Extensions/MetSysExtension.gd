var _name: String
var _key: StringName

static func load_from(path: String) -> MetroidvaniaSystem.MetSysExtension:
	var cfg := ConfigFile.new()
	if cfg.load(path.path_join("Extension.cfg")) != OK:
		return null
	
	var script_name: String = cfg.get_value("extension", "script", "")
	
	var scr: Script = load(path.path_join(script_name))
	if not scr:
		return null
	
	var extension: MetroidvaniaSystem.MetSysExtension = scr.new()
	extension._name = cfg.get_value("extension", "name", "???")
	extension._key = cfg.get_value("extension", "key", &"")
	return extension

func _enable() -> void:
	pass

func _disable() -> void:
	pass

func _initialize_game(game: MetroidvaniaSystem.MetSysGame):
	pass
