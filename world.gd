extends Node2D

@onready var sfx_game = $sfx_game
func _ready() -> void:
	sfx_game.play()
