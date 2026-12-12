extends Area2D

var attackTime: float = 1.0
var attackCooldown: float = 1.0
var cooldownCurrTime: float = 1.0

var maxRadius: float = 50.0 
var active: bool = false
var my_id = randi()

func _ready() -> void:
	my_id = randi()
	monitoring = false
	$CPUParticles2D.emission_sphere_radius = $CollisionShape2D.shape.radius
	maxRadius = $CollisionShape2D.shape.radius

func _process(delta: float) -> void:
	if not active:
		cooldownCurrTime += delta
		
	if Input.is_action_just_pressed("aoe") and cooldownCurrTime >= attackCooldown:
		start_attack()

func start_attack() -> void:
	active = true
	cooldownCurrTime = 0.0
	monitoring = true
	
	$CPUParticles2D.emitting = true
	
	var tween = create_tween()
	tween.tween_property($CollisionShape2D.shape, "radius", maxRadius, attackTime)
	tween.parallel().tween_property($CPUParticles2D, "emission_sphere_radius", maxRadius, attackTime)
	
	tween.finished.connect(_reset_attack)

func _reset_attack() -> void:
	active = false
	monitoring = false
	my_id = randi()
	
	$CPUParticles2D.emitting = false
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.hurt(my_id, 50)
