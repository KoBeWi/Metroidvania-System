@tool
extends EditorScript

static var persist: EditorScript

func _run() -> void:
	persist = self
	
	var generator := preload("uid://27rm74f8usdo")
	for scene in MetSys.map_data.assigned_scenes:
		print("Generating %s..." % MetSys.map_data.get_room_friendly_name(scene))
		EditorInterface.open_scene_from_path(scene)
		
		await Engine.get_main_loop().process_frame
		await Engine.get_main_loop().process_frame
		
		var gen := generator.new()
		gen._run()
		
		EditorInterface.close_scene()
	
	persist = null
