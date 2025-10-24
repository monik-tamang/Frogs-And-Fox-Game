extends Button


func _on_pressed() -> void:
	Game.valueReset()
	Utilities.loadGame()
	get_tree().change_scene_to_file("res://world.tscn")
