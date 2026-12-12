extends Node2D


const ENEMY = preload("uid://olx0r3uiayh2")
var population = 10


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		spawn_enemy()


func spawn_enemy():
	
	var viewport_size = get_viewport().get_visible_rect().size
	var camera_offset = Globals.player_pos
	
	var random_pos = Vector2(
		randf_range(camera_offset.x, viewport_size.x),
		randf_range(camera_offset.y, viewport_size.y)
	)
	
	var enemy = ENEMY.instantiate()
	add_child(enemy)
	
	if randf() < 0.2:
		enemy.whoami = "LETTER"
	else:
		enemy.whoami = "CLOSE"
	
	enemy.global_position = random_pos
