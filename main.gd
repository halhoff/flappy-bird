extends Node

@export var pipe_scene: PackedScene
var score
var is_game_over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	is_game_over = true
	$PipeTimer.stop()
	$Player.hide()
	$Player/CollisionShape2D.set_deferred("disabled", true)
	$HUD/Message.show()
	$HUD/SubMessage.show()


func new_game():
	get_tree().call_group("pipes", "queue_free")
	is_game_over = false
	$HUD/Message.hide()
	$HUD/SubMessage.hide()
	score = 0
	$HUD/ScoreLabel.text = "0"
	$Player.start($StartPosition.position)
	$StartTimer.start()


func _on_start_timer_timeout() -> void:
	$PipeTimer.start()
	_on_pipe_timer_timeout()


func _on_pipe_timer_timeout() -> void:
	var pipe = pipe_scene.instantiate()

	var offset = Vector2(0.0, randi_range(-225, 225))
	pipe.position = $PipeSpawnLocation.position + offset

	add_child(pipe)


func _on_player_passed() -> void:
	score += 1
	$HUD/ScoreLabel.text = str(score)


func _unhandled_input(event: InputEvent) -> void:
	if is_game_over and event is InputEventKey and event.keycode == KEY_ENTER and event.pressed and not event.echo:
		new_game()
