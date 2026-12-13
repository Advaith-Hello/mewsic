extends Area2D

var input_vel: Vector2
var input_dir: Vector2

var vel: Vector2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_rotation = input_dir.angle()
	await get_tree().create_timer(2.0).timeout
	queue_free()


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.die()
