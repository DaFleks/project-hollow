extends CharacterBody3D

@export var move_speed: float = 3.0
@export var gravity: float = 9.8

func _physics_process(delta: float) -> void:
    ############################
    # MOVEMENT #
    ############################
    #   When one of the Input keys are pressed, get_vector checks it and accordingly stores the V2 value in input_direction
    var input_direction: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")

    #   Using that value, the velocity is determined based on the input pressed
    velocity.x = input_direction.x * move_speed
    velocity.z = input_direction.y * move_speed

    ############################
    # GRAVITY #
    ############################

    if not is_on_floor():
        #   Fall at the rate of gravity by delta if not on the floor
        velocity.y -= gravity * delta

    move_and_slide()
