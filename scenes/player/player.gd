extends CharacterBody3D

@export var move_speed: float = 3.0
@export var gravity: float = 9.8
@export var jump_force: float = 3
@export var mouse_sensitivity: float = 0.002

@onready var head: Node3D = $Head
@onready var interaction_ray: RayCast3D = $Head/Camera3D/InteractionRay
@onready var focus_description: Label = $Hud/FocusDescription

var focused_object: InspectableObject = null;

func _ready() -> void:
	#	Hides the cursoor and keeps it centered
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	get_movement_input()
	falling_gravity(delta)
	move_and_slide()
	update_focus()

func _unhandled_input(event: InputEvent) -> void:
	mouse_look(event)

	#	Interact (E)
	if event.is_action_pressed("interact"):
		#	Checking to see if the Interaction Ray collides with any object
		if interaction_ray.is_colliding():
			#	If it does, store the object in target
			var target: Object = interaction_ray.get_collider()

			#	Check to see if it's an Inspectable Object, if it is, call its examine function
			if target is InspectableObject:
				target.examine()

	#	Temporary ESC exit game
	if event.is_action_pressed("ui_cancel"):
		get_tree().quit()

############################
# MOVEMENT INPUT #
############################
func get_movement_input() -> void:
	#	WASD
	#   When one of the Input keys are pressed, get_vector checks it and accordingly stores the V2 value in input_direction
	var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")

	#	Capture direction local to the Player and convert it to a Vector3
	var local_direction: Vector3 = Vector3(
		input_direction.x,
		0,
		input_direction.y
	)

	#	Multiplay that with the basis so that when moving is oriented based on where the Player is facing
	var direction: Vector3 = transform.basis * local_direction

	#   Using that value, the velocity is determined based on the input pressed
	velocity.x = direction.x * move_speed
	velocity.z = direction.z * move_speed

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

############################
# MOUSE LOOK #
############################
func mouse_look(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * mouse_sensitivity)
		head.rotate_x(-event.relative.y * mouse_sensitivity)
		head.rotation.x = clampf(head.rotation.x, deg_to_rad(-85.0), deg_to_rad(85.0))

func update_focus() -> void:
	var new_object: InspectableObject = null

	if interaction_ray.is_colliding():
		#	If it does, store the object in target
		var target: Object = interaction_ray.get_collider()

		#	Check to see if it's an Inspectable Object, if it is, call its examine function
		if target is InspectableObject:
			new_object = target

	if new_object != focused_object:
		focused_object = new_object

		if focused_object != null:
			focus_description.text = focused_object.description
			focus_description.show()
		else:
			focus_description.hide()
