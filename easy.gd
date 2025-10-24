extends Button

func _on_ready() -> void:
	visible = false

func _on_level_pressed() -> void:
	visible = true

func _on_pressed() -> void:
	Game.Level = 0
