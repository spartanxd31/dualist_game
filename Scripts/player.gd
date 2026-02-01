extends CharacterBody2D

@export var speed = 10.0
@export var jump_power = 10.0
@onready var gun = $Gun

var speed_multiplier = 30.0
var jump_multiplier = -30.0
var direction = 0.0
#const SPEED = 100.0
#const JUMP_VELOCITY = -300.0dadadad a


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("attack"):
		gun.shoot()
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_power * jump_multiplier

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Vector2(Input.get_axis("move_left", "move_right"),0)
	if direction != Vector2.ZERO:
	# Now this comparison works!
		if direction.x > 0:
			velocity.x = direction.x * speed * speed_multiplier
		elif direction.x < 0:
			velocity.x = direction.x * speed * speed_multiplier
	else:
		velocity.x = move_toward(velocity.x, 0, speed* speed_multiplier)
	#if direction:
#		velocity.x = direction * speed * speed_multiplier
#	else:
#		velocity.x = move_toward(velocity.x, 0, speed* speed_multiplier)

	if direction != Vector2.ZERO:
		gun.setup_direction(direction)

	move_and_slide()
