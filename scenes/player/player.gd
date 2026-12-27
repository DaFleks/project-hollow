extends CharacterBody3D

@export var move_speed: float = 3.0
@export var gravity: float = 9.8
@export var jump_force: float = 3

func _physics_process(delta: float) -> void:
	get_movement_input()
	falling_gravity(delta)
	move_and_slide()

############################
# MOVEMENT INPUT #
############################

func get_movement_input() -> void:
	#	WASD
	#   When one of the Input keys are pressed, get_vector checks it and accordingly stores the V2 value in input_direction
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")

	#   Using that value, the velocity is determined based on the input pressed
	velocity.x = input_direction.x * move_speed
	velocity.z = input_direction.y * move_speed

	# JUMPING
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_force

############################
# GRAVITY #
############################

func falling_gravity(delta: float) -> void:
	if not is_on_floor():
		#   Fall at the rate of gravity by delta if not on the floor
		velocity.y -= gravity * delta
