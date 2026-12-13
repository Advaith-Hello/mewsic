extends Node2D


const ENEMY = preload("uid://olx0r3uiayh2")
var population_start = 10


func _ready() -> void:
	for i in range(population_start * (1.2 ** Globals.wave)):
		Globals.enemies += 1
		spawn_enemy()


func spawn_enemy():
	
	var new_pos
	
	if randf() < 0.5: # UD
		new_pos = Vector2(
			randf_range(-1600.0, 1600.0),
			randf_range(700, 950) * (1.0 if randf() < 0.5 else -1.0)
		)
	else: # LR
		new_pos = Vector2(
			randf_range(1200.0, 1600.0) * (1.0 if randf() < 0.5 else -1.0),
			randf_range(-950.0, 950.0)
		)
	
	var enemy = ENEMY.instantiate()
	add_child(enemy)
	
	if randf() < 0.2: enemy.whoami = "LETTER"
	else: enemy.whoami = "CLOSE"
	
	enemy.global_position = new_pos
