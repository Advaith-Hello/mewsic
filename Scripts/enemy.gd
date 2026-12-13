extends CharacterBody2D

const PAGES = preload("uid://cdvh3smirlmek")

const SPEED: float   = 100.0
const ENEMY_TOUCHING = 100.0

const DISTANCE_MIN = 300.0
const DISTANCE_MAX = 500.0

const UD_BOB = 0.05
const LR_BOB = 0.05
const BOB_SPEED = 10.0

var my_bob_offset
var my_stand_dist
var at_spot
var whoami

var damageSpeed = 5.0
var melee_attack_cooldown = 0.5
var melee_attack_damage = 2.0

var health: int = 100
var ids_seen: Array[int]

@onready var sprite = $AnimatedSprite2D

var max_angle_offset: float = 10.0 
var wander_time: float = 0.5
var turn_speed: float = 5.0
var letter_damage: float = 5.0 # per second
var close_damage: float = 10.0

var targetDirection: Vector2 = Vector2.ZERO
var realTargetDirection: Vector2 = Vector2.ZERO
var currDirection: Vector2 = Vector2.ZERO
var timer: float = 0.0
var up_timer: float = 0.0
var prev_attack_timer: float = 0.0

func _ready() -> void:
	my_bob_offset = randf_range(-PI, PI)
	my_stand_dist = randf_range(DISTANCE_MIN, DISTANCE_MAX)
	newDirection()
	currDirection = targetDirection
	$LetterSpam.monitoring = false

func newDirection() -> void:
	
	var go_to_location
	
	if whoami == "LETTER":
		go_to_location = (Globals.player_pos + my_stand_dist * 
			Vector2.RIGHT.rotated(my_bob_offset))
	else:
		go_to_location = Globals.player_pos
	
	var direction = global_position.direction_to(go_to_location)
	
	var random_angle = deg_to_rad(randf_range(-max_angle_offset, max_angle_offset))
	if at_spot: random_angle = 0.0
	
	targetDirection = direction.rotated(random_angle)
	realTargetDirection = direction

func hurt(id: int, damage: int):
	if id in ids_seen: return
	ids_seen.append(id)
	health -= damage
	$AnimatedSprite2D.self_modulate = Color(1.0, 0.0, 0.0, 1.0)

func die():
	if not is_queued_for_deletion():
		$CPUParticles2D.emitting = true
		$CPUParticles2D.reparent(get_parent())
		
		var page = PAGES.instantiate()
		get_parent().add_child.call_deferred(page)
		page.global_position = global_position
		if whoami == "LETTER": page.value *= 2
		
		Globals.enemies -= 1
		queue_free()

func _process(delta: float) -> void:
	
	prev_attack_timer += delta
	
	if whoami == "LETTER":
		$AnimatedSprite2D.self_modulate = Color(0.0, 0.594, 0.725, 1.0)
	$AnimatedSprite2D.self_modulate.g = lerpf(
		$AnimatedSprite2D.self_modulate.g, 1.0, delta * damageSpeed)
	$AnimatedSprite2D.self_modulate.b = lerpf(
		$AnimatedSprite2D.self_modulate.b, 1.0, delta * damageSpeed)
	
	if health <= 0.0: die()
	up_timer += delta
	sprite.scale.x = 8.0 * (1.0 + (LR_BOB *  sin(BOB_SPEED * (up_timer + my_bob_offset))))
	sprite.scale.y = 8.0 * (1.0 + (UD_BOB * -sin(BOB_SPEED * (up_timer + my_bob_offset))))
	
	if $LetterSpam.monitoring and whoami == "LETTER":
		for body: Node2D in $LetterSpam.get_overlapping_bodies():
			if body.is_in_group("player"):
				body.hurt(letter_damage * delta)

func set_anim(dir: Vector2):
	sprite.flip_h = (dir.x > 0.0) == (dir.y > 0.0)
	if dir.y > 0.0:
		if at_spot: sprite.play("open_bottom")
		else: sprite.play("move_bottom")
	else:
		if at_spot: sprite.play("open_top")
		else: sprite.play("move_top")

func _physics_process(delta: float) -> void:
	
	var go_to_location = Globals.player_pos
	
	go_to_location += (my_stand_dist 
		* Vector2.RIGHT.rotated(my_bob_offset)
		* int(whoami == "LETTER"))
	
	at_spot = global_position.distance_to(go_to_location) < ENEMY_TOUCHING
	
	timer -= delta
	if timer <= 0:
		newDirection()
		timer = wander_time
	if ((at_spot and whoami == "LETTER") or 
		(Globals.player_pos.distance_to(global_position) < ENEMY_TOUCHING
		and whoami == "CLOSE")):
		attack()
	
	currDirection = currDirection.slerp(targetDirection, turn_speed * delta)
	var realCurrDirection = currDirection.slerp(
		realTargetDirection, turn_speed * delta)
	
	if not at_spot and whoami == "LETTER":
		set_anim(realCurrDirection)
		$LetterSpam.monitoring = false
		$LetterSpam/CPUParticles2D.emitting = false
	else:
		var player_dir = Globals.player_pos.direction_to(global_position)
		set_anim(player_dir)
		
	
	if not at_spot:
		velocity = currDirection * SPEED
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()

func attack():
	if whoami == "LETTER":
		$LetterSpam/CPUParticles2D.emitting = true
	
		var directionAngle = global_position.direction_to(Globals.player_pos).angle()
		
		$LetterSpam.rotation = directionAngle
		$LetterSpam/CPUParticles2D.gravity = Vector2(cos(directionAngle) * DISTANCE_MAX, sin(directionAngle) * DISTANCE_MAX)
		$LetterSpam.monitoring = true
	else:
		if prev_attack_timer > melee_attack_cooldown:
			prev_attack_timer = 0.0   
			Globals.player.hurt(melee_attack_damage)
