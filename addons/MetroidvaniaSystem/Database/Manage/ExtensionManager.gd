@tool
extends VBoxContainer

@onready var extension_container: VBoxContainer = %ExtensionList

var extension_list: Array[MetroidvaniaSystem.MetSysExtension]

func _ready() -> void:
	var enabled_extensions := MetSys.settings._enabled_extensions
	
	var info := ConfigFile.new()
	for dir in DirAccess.get_directories_at(MetroidvaniaSystem.EXTENSION_DIRECTORY):
		var extension := MetroidvaniaSystem.MetSysExtension.load_from(MetroidvaniaSystem.EXTENSION_DIRECTORY.path_join(dir))
		if not extension:
			continue
		
		extension_list.append(extension)
		
		var button := CheckButton.new()
		button.text = extension._name
		button.auto_translate_mode = Node.AUTO_TRANSLATE_MODE_DISABLED
		button.button_pressed = extension._key in enabled_extensions
		extension_container.add_child(button)
		button.toggled.connect(_extension_toggled.bind(extension))

func _extension_toggled(enabled: bool, extension: MetroidvaniaSystem.MetSysExtension):
	var enabled_extensions := MetSys.settings._enabled_extensions
	if enabled:
		enabled_extensions.append(extension._key)
		extension._enable()
	else:
		extension._disable()
		enabled_extensions.erase(extension._key)
	
	ResourceSaver.save(MetSys.settings)
