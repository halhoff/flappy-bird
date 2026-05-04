extends CharacterBody2D

signal hit
signal passed

const SPEED = 300.0
const JUMP_VELOCITY = -200.0


func _ready():
	hide()


func _physics_process(delta: float) -> void:
	if position.y > get_viewport_rect().size.y:
		hit.emit()

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()


func start(pos):
	position = pos
	velocity = Vector2.ZERO
	show()
	$CollisionShape2D.disabled = false
