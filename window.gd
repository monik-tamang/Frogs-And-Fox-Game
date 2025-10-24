extends Window

func _on_close_requested() -> void:
	get_tree().change_scene_to_file("res://world.tscn")
