extends Area2D

var input_vel: Vector2
var input_dir: Vector2

var vel: Vector2
var my_id = randi()


func _ready() -> void:
	my_id = randi()
	global_rotation = input_dir.angle()
	await get_tree().create_timer(0.2).timeout
	queue_free()


func _process(_delta: float) -> void:
	global_position = Globals.player_pos


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.die()
