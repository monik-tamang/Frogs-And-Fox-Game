extends Node2D

@onready var sfx_game = $sfx_game

func _ready():
	# save default value for HP and Gold then load the game
	# Utilities.saveGame()
	Game.valueReset()
	Utilities.loadGame()
	

func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Instruction.tscn")
