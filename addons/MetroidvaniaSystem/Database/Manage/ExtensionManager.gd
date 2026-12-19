@tool
extends VBoxContainer

const MetSysExtension = preload("uid://c5ekld7ywif6")

@onready var extension_container: VBoxContainer = %ExtensionList

var extension_list: Array[MetSysExtension]

func _ready() -> void:
	var enabled_extensions := MetSys.settings._enabled_extensions
	const extension_root = "res://addons/MetroidvaniaSystem/Extensions"
	
	var info := ConfigFile.new()
	for dir in DirAccess.get_directories_at(extension_root):
		if info.load(extension_root.path_join(dir).path_join("Extension.cfg")) != OK:
			continue
		
		var script_name: String = info.get_value("extension", "script", "")
		var script_path := extension_root.path_join(dir).path_join(script_name)
		if not ResourceLoader.exists(script_path):
			continue
		
		var extension: MetSysExtension = load(script_path).new()
		extension._name = info.get_value("extension", "name", "???")
		extension._key = info.get_value("extension", "key", &"")
		extension_list.append(extension)
		
		var button := CheckButton.new()
		button.text = extension._name
		button.button_pressed = extension._key in enabled_extensions
		extension_container.add_child(button)
		button.toggled.connect(_extension_toggled.bind(extension))

func _extension_toggled(enabled: bool, extension: MetSysExtension):
	var enabled_extensions := MetSys.settings._enabled_extensions
	if enabled:
		enabled_extensions.append(extension._key)
		extension._enable()
	else:
		extension._disable()
		enabled_extensions.erase(extension._key)
