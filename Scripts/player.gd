extends CharacterBody2D

const BULLET = preload("uid://cmlr5xmnev6ed")

const RECOIL_SPEED = 200.0

var curr_speed = Globals.move_speed
var damageSpeed = 5.0

var the_timer = 0.0
var recoil_timer = 0.0
var recoil_cooldown = 0.2

var cranked_to_11_timer = INF
var move_dir = Vector2.RIGHT

var attackTimer: float = min(1, Globals.instrument)
var attackCoolDown = min(1, Globals.instrument)

func hurt(damage: float):
	Globals.player_health -= damage
	$AnimatedSprite2D.self_modulate = Color(1.0, 0.0, 0.0, 1.0)


func _ready() -> void:
	Globals.player = self
	$"../GameMusic".play()
	


func _process(delta: float) -> void:
	
	the_timer += delta
	
	$PageArea/CollisionShape2D2.shape.radius = Globals.magnet_radius
	
	$AnimatedSprite2D.self_modulate.g = lerpf(
		$AnimatedSprite2D.self_modulate.g, 1.0, delta * damageSpeed)
	$AnimatedSprite2D.self_modulate.b = lerpf(
		$AnimatedSprite2D.self_modulate.b, 1.0, delta * damageSpeed)
	
	if Globals.player_health <= 0:
		get_tree().change_scene_to_file("uid://de3ffvbcilr8m")
	
	if Globals.enemies == 0:
		Globals.player_hearts = 5
		Globals.player_health = 100.0
		Globals.wave += 1
		get_tree().change_scene_to_file.call_deferred("uid://bmulo4bne8pkr")
	
	if Globals.cranked_to_11 > 100.0:
		Globals.cranked_to_11 = 0.0
		cranked_to_11_timer = 0.0
		Globals.is_cranked_to_11 = true
	
	if Globals.is_cranked_to_11:
		$ColorRect.color.a = 0.2 + (sin(the_timer * 20.0) * 0.1)
	else:
		$ColorRect.color.a = 0


func _physics_process(delta: float) -> void:
	
	attackTimer += delta
	recoil_timer += delta
	cranked_to_11_timer += delta
	
	if cranked_to_11_timer > 11.0:
		Globals.is_cranked_to_11 = false
	
	Globals.player_pos = global_position
	
	var input_dir := Input.get_vector("left", "right", "up", "down")
	if input_dir.direction_to(Vector2.ZERO): move_dir = input_dir
	
	if input_dir != Vector2.ZERO:
		velocity = input_dir * curr_speed
		$AnimatedSprite2D.play("walking")
		
		if input_dir.x != 0:
			$AnimatedSprite2D.flip_h = input_dir.x > 0
	else:
		velocity.x = move_toward(velocity.x, 0, curr_speed)
		velocity.y = move_toward(velocity.y, 0, curr_speed)
	
	if recoil_timer >= recoil_cooldown: curr_speed = Globals.move_speed
	
	if Input.is_action_just_pressed("ui_accept") and attackTimer >= attackCoolDown:
		attackTimer = 0.0
		
		var attack = Globals.instruments[Globals.instrument].instantiate()
		attack.global_position = global_position
		
		if Globals.instrument == 0:
			attack.input_vel = move_dir * Globals.move_speed
			attack.input_dir = move_dir
			recoil_timer = recoil_cooldown
			curr_speed = RECOIL_SPEED
		
		if Globals.instrument == 1:
			attack.input_dir = move_dir
		
		if Globals.is_cranked_to_11:
			attack.scale *= 2
		get_tree().root.add_child(attack)

	move_and_slide()
