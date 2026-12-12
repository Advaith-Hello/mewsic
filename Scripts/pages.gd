extends Area2D

var value = 5
var target
var entered = false

var zero_distance = 50.0
var vel = 0.0

func _process(delta: float) -> void:
	target = Globals.player_pos
	#if entered:
		#var weight = 1.0 - exp(-delta)
		#global_position = global_position.lerp(target, weight)
	if entered:
		var dist = zero_distance - Globals.player_pos.distance_to(global_position)
		vel += 0.02 * dist * delta
		global_position += vel * Globals.player_pos.direction_to(global_position).normalized()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("magnet"):
		entered = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Globals.money += randi_range(1, value)
		queue_free()
