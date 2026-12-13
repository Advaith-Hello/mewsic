extends Area2D

var input_vel: Vector2
var input_dir: Vector2

var vel: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_rotation = input_dir.angle()
	vel = input_vel + (Globals.instrumentStrength[0] * input_dir)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += vel * delta
	if global_position.distance_squared_to(Globals.player_pos) > 2000.0 ** 2:
		queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.die()
		queue_free()
