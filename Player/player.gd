extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -400.0

var footstep_frames: Array = [1, 3, 5]


# creating a variable that access the AnimationPlayer
@onready var player_animation = get_node("AnimationPlayer")
@onready var sfx_jump = $sfx_jump
@onready var sfx_grass = $sfx_grass


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		player_animation.play("Jump")
		sfx_jump.play()
		
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	

	if direction == -1:
		get_node("AnimatedSprite2D").flip_h = true
	elif direction == 1:
		get_node("AnimatedSprite2D").flip_h = false

	if direction:
		velocity.x = direction * SPEED
		if velocity.y == 0:
			player_animation.play("Run")
			
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if velocity.y == 0:
			player_animation.play("Idle")
			
	if velocity.y > 0:
		player_animation.play("Fall")
		
	if Game.player_HP <= 0:
		queue_free()
		get_tree().change_scene_to_file("res://game_over.tscn")

	move_and_slide()


func _on_animated_sprite_2d_frame_changed() -> void:
	if $AnimatedSprite2D.animation == "Idle": return
	if $AnimatedSprite2D.animation == "Jump": return
	if $AnimatedSprite2D.animation == "Death": return
	
	if $AnimatedSprite2D.frame in footstep_frames: 
		print("footstep_frmes", footstep_frames.size())
		sfx_grass.play() 
