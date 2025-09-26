extends CharacterBody2D

const SPEED = 10000.0
const JUMP_VELOCITY = -9000.0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	# Flip character vertically when pressing S
	if Input.is_action_pressed("flip"): # map this to S key
		$Sprite2D.flip_v = true
	else:
		$Sprite2D.flip_v = false

	# Check if player has fallen into lava (bottom of level)
	if global_position.y > -53262.0: # adjust this number to match your lava height
		get_tree().change_scene_to_file("res://dead_menu.tscn")
