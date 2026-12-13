extends Area2D


const DISTANCE_MAX = 1000.0

var input_dir: Vector2

var attackTime: float = 3.0
var my_id = randi()
var start_attack_var = false

func _ready() -> void:
	my_id = randi()

func _process(_delta: float) -> void:
	if start_attack_var: start_attack()
	global_position = Globals.player_pos

func start_attack() -> void:
	start_attack_var = false
	queue_free.call_deferred()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.hurt(my_id, 50)
