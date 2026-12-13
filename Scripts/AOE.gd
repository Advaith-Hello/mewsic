extends Area2D

var attackTime: float = 1.0

var maxRadius: float = 50.0 
var my_id = randi()

func _ready() -> void:
	my_id = randi()
	$CPUParticles2D.emission_sphere_radius = $CollisionShape2D.shape.radius
	maxRadius = $CollisionShape2D.shape.radius

	start_attack()

func _process(_delta: float) -> void:
	global_position = Globals.player_pos

func start_attack() -> void:
	monitoring = true
	$CPUParticles2D.emitting = true
	
	var tween = create_tween()
	tween.tween_property($CollisionShape2D.shape, "radius", maxRadius, attackTime)
	tween.parallel().tween_property($CPUParticles2D, "emission_sphere_radius", maxRadius, attackTime)
	
	tween.finished.connect(queue_free)
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.hurt(my_id, Globals.instrumentStrength[1])
