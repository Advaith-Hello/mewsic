extends Node

var instrument: int = 0

var instruments: Array[PackedScene] = [
	preload("uid://cmlr5xmnev6ed"), # Bullet
	preload("uid://cita75seheigd"),  # Guitar
	preload("uid://dppuw4xjdau53")  # Drums
]

var instrumentStrength: Array = [500.0, 50.0, 10.0, 10.0]

var player: CharacterBody2D
var player_pos: Vector2
var player_health: float = 100.0
var player_hearts: int = 5
var magnet_radius: float = 50.0

var shop_music_position: float = 0.0

var move_speed = 500.0
var enemies: int = 0
var money: int = 0
var regen: float = 2.0

var wave: int = 0
var enemyMoney: float = 5.0

var cranked_to_11: float = 0.0
var is_cranked_to_11: bool = false

var initialCost: int = 10
var shopMoney: Array = [initialCost, initialCost, initialCost, initialCost]
var shopClick: Array = [0, 0, 0, 0]

func change_scene(new_scene: String) -> void:
	
	var fade_rect = ColorRect.new()
	fade_rect.color = Color(0.0, 0.0, 0.0, 0.0)
	fade_rect.size = Vector2(8192, 4096)
	fade_rect.global_position = Vector2(4096, 2048)
	get_tree().root.add_child(fade_rect)
	
	var tween = create_tween()
	tween.tween_property(fade_rect, "color:a", 1.0, 0.25)
	await tween.finished
	get_tree().change_scene_to_file(new_scene)
	
	tween = create_tween()
	tween.tween_property(fade_rect, "color:a", 0.0, 0.25)
	await tween.finished
	fade_rect.queue_free()
