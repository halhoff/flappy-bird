extends Node2D

var speed = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += Vector2.LEFT * speed * delta
	if position.x < -64:
		queue_free()


func _on_pipe_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		body.hit.emit()


func _on_between_body_entered(body: Node2D) -> void:
	if (body.name == "Player"):
		body.passed.emit()
