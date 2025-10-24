extends CharacterBody2D

var SPEED = 50.0
var JUMP_VELOCITY = -100.0
var player
var chase = false 
var is_stopped = false

@onready var sfx_death = $sfx_death

func _ready():
	if Game.Level == 1:
		SPEED = 100.0
		JUMP_VELOCITY = -250.0
	elif Game.Level == 2:
		SPEED = 200.0
		JUMP_VELOCITY = -400.0
		
	get_node("AnimatedSprite2D").play("Idle")


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		# frog gravity
		velocity += get_gravity() * delta
	
	# inside the range
	if chase == true:
		if get_node("AnimatedSprite2D").animation != "Death":
			if is_on_floor():
				velocity.y = JUMP_VELOCITY
				get_node("AnimatedSprite2D").play("Jump")
			
			if velocity.y > 0:
				get_node("AnimatedSprite2D").play("Fall")
				
			player = get_node("../../Player/Player")
			# normalization() get direction and distance or magnitude close to 1
			# it helps to keep the speed constant (keeping the distance constact = 1)
			var direction = (player.position - self.position).normalized()
			# right side
			if direction.x > 0:
				get_node("AnimatedSprite2D").flip_h = true
			# left side
			else:
				get_node("AnimatedSprite2D").flip_h = false

			# velocity of frog
			
			velocity.x = direction.x * SPEED
			

	# outside the range
	else:
		if get_node("AnimatedSprite2D").animation != "Death":
			get_node("AnimatedSprite2D").play("Idle")

		velocity.x = 0

	move_and_slide()


func _on_player_detection_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		chase = true


func _on_player_detection_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		chase = false


func _on_player_death_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		death()


func _on_player_collision_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		Game.player_HP -= 20
		death()


func death():
	chase = false

	get_node("AnimatedSprite2D").play("Death")
	
	sfx_death.play()
	await get_node("AnimatedSprite2D").animation_finished
	self.queue_free()
	Game.Frogs -= 1
