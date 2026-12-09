extends CharacterBody2D

const SPEED: float = 100.0

const DISTANCE_MIN = 300.0
const DISTANCE_MAX = 500.0

const UD_BOB = 0.05
const LR_BOB = 0.05
const BOB_SPEED = 10.0

var my_bob_offset
var my_stand_dist
var at_spot

@onready var sprite = $AnimatedSprite2D

var max_angle_offset: float = 10.0 
var wander_time: float = 0.5
var turn_speed: float = 5.0

var targetDirection: Vector2 = Vector2.ZERO
var realTargetDirection: Vector2 = Vector2.ZERO
var currDirection: Vector2 = Vector2.ZERO
var timer: float = 0.0
var up_timer: float = 0.0

func _ready() -> void:
	my_bob_offset = randf_range(-PI, PI)
	my_stand_dist = randf_range(DISTANCE_MIN, DISTANCE_MAX)
	newDirection()
	currDirection = targetDirection

func newDirection() -> void:
	var go_to_location = (Globals.player_pos + my_stand_dist * 
		Vector2.RIGHT.rotated(my_bob_offset))
	var direction = global_position.direction_to(go_to_location)
	
	var random_angle = deg_to_rad(randf_range(-max_angle_offset, max_angle_offset))
	if at_spot: random_angle = 0.0
	
	targetDirection = direction.rotated(random_angle)
	realTargetDirection = direction

func die():
	if not is_queued_for_deletion():
		$CPUParticles2D.emitting = true
		$CPUParticles2D.reparent(get_parent())
		queue_free()

func _process(delta: float) -> void:
	up_timer += delta
	sprite.scale.x = 8.0 * (1.0 + (LR_BOB *  sin(BOB_SPEED * (up_timer + my_bob_offset))))
	sprite.scale.y = 8.0 * (1.0 + (UD_BOB * -sin(BOB_SPEED * (up_timer + my_bob_offset))))

func set_anim(dir: Vector2):
	sprite.flip_h = (dir.x < 0.0) == (dir.y < 0.0)
	if dir.y > 0.0:
		if at_spot: sprite.play("open_bottom")
		else: sprite.play("move_bottom")
	else:
		if at_spot: sprite.play("open_top")
		else: sprite.play("move_top")

func _physics_process(delta: float) -> void:
	
	var go_to_location = (Globals.player_pos + my_stand_dist * 
		Vector2.RIGHT.rotated(my_bob_offset))
	
	at_spot = global_position.distance_to(go_to_location) < 100.0
	
	timer -= delta
	if timer <= 0:
		newDirection()
		timer = wander_time
	if at_spot:
		attack()
	
	currDirection = currDirection.slerp(targetDirection, turn_speed * delta)
	var realCurrDirection = currDirection.slerp(
		realTargetDirection, turn_speed * delta)
	
	if not at_spot:
		set_anim(realCurrDirection)
	else:
		var player_dir = Globals.player_pos.direction_to(global_position)
		set_anim(player_dir)
		
	
	if not at_spot:
		velocity = currDirection * SPEED
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()


func attack():
	pass
