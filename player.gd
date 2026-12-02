extends CharacterBody2D

@export var base_speed: float = 200
@export var max_speed: float = 600
@export var acceleration: float = 150
@export var acceleration_air: float = 90

var current_speed: float
const JUMP_VELOCITY = -280

func _ready() -> void:
	current_speed = base_speed

func _physics_process(delta: float) -> void:

	var direction := Input.get_axis("ui_left", "ui_right")
	if is_on_floor():
	
		if direction != 0: #!= 0 means is not equal to zero
		
			current_speed = move_toward(current_speed, max_speed, acceleration * delta)
		else:
	
			current_speed = base_speed
	else:
		
		if direction != 0: #!= 0 means is not equal to zero
		
			current_speed = move_toward(current_speed, max_speed, acceleration_air * delta)
		else:
	
			current_speed = base_speed


	velocity.x = direction * current_speed

	
	
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	


	move_and_slide()
