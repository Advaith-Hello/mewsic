extends Node2D


const TILE_SIZE = 16.0

@onready var real_tile_size = TILE_SIZE * scale.x


func _process(_delta: float) -> void:
	global_position = Globals.player_pos.snapped(
		Vector2(real_tile_size, real_tile_size))
