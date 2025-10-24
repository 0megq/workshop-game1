extends CharacterBody2D

const speed: float = 200
const gravity: float = 1000
const jump_speed: float = 300

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	animate()
	move(delta)

func animate() -> void:
	sprite.play("walk")

func move(delta: float) -> void:
	var h_input: float
	h_input = Input.get_axis("ui_left", "ui_right")
	
	if h_input == 1:
		sprite.flip_h = false
	elif h_input == -1:
		sprite.flip_h = true
	
	velocity.x = h_input * speed
	
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = -jump_speed
	
	velocity.y = velocity.y + gravity * delta
	
	move_and_slide()
	
	
