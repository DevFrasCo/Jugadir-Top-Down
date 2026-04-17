extends CharacterBody2D

var speed: float = 100
var last_direction: String = "down_right"

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	get_input()
	move_and_slide()

func get_input():
	var input_direction = Input.get_vector("left", "right", "up", "down")

	if input_direction == Vector2.ZERO:
		velocity = Vector2.ZERO
		update_animation("idle")
		return

	velocity = input_direction * speed

	last_direction = get_direction(input_direction)
	update_animation("run")


func get_direction(dir: Vector2) -> String:
	if dir.x < 0:
		return "down_left"
	elif dir.x > 0:
		return "down_right"
	else:
		# Si no hay input horizontal, mantenemos la última dirección
		return last_direction


func update_animation(state: String):
	anim.play(state + "_" + last_direction)
