extends "../MetSysExtension.gd"

func _enable() -> void:
	MetSys.settings.discover_whole_rooms = true
	MetSys.settings.theme = preload("uid://do6um2iibxy0k")

func _disable() -> void:
	MetSys.settings.discover_whole_rooms = false
	MetSys.settings.theme = preload("uid://bt6s3nd8xo6b")

func _initialize_game(game: MetroidvaniaSystem.MetSysGame):
	game.add_module("uid://bjss5frdrne0k")
