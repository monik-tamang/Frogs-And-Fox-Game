extends Node


var Frog = preload("res://frog.tscn")


func _on_timer_timeout() -> void:
	if Game.Frogs < 5:
		var frogTemp = Frog.instantiate()
		var randomNumberGenerator = RandomNumberGenerator.new()
		var ranint = randomNumberGenerator.randi_range(350, 675)
		frogTemp.position = Vector2(ranint, 490)
		add_child(frogTemp)
		Game.Frogs += 1
	
