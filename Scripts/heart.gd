extends AnimatedSprite2D


@export var whoami: int

var dead_heart = false


func _ready() -> void:
	flip_h = true


func _process(delta: float) -> void:
	if dead_heart: return
	var health_for_me = Globals.player_health - (whoami * 20.0)
	play("normal")
	frame = 4 - clamp(floor(health_for_me / 5.0), 0, 4)
	if health_for_me < 20.0:
		Globals.player_health += Globals.regen * delta
		Globals.player_health = min((whoami + 1) * 20.0, Globals.player_health)
	if health_for_me < 0.0:
		Globals.player_hearts -= 1
		dead_heart = true
		play("death")
