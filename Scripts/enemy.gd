extends CharacterBody2D

const SPEED: float = 100.0

const UD_BOB = 0.05
const LR_BOB = 0.05
const BOB_SPEED = 10.0

var my_bob_offset

@onready var sprite = $AnimatedSprite2D

var max_angle_offset: float = 45.0 
var wander_time: float = 0.5
var turn_speed: float = 5.0

var targetDirection: Vector2 = Vector2.ZERO
var currDirection: Vector2 = Vector2.ZERO
var timer: float = 0.0
var up_timer: float = 0.0

func _ready() -> void:
	newDirection()
	currDirection = targetDirection
	my_bob_offset = randf_range(-PI, PI)

func newDirection() -> void:
	var direction = global_position.direction_to(Globals.player_pos)
	
	var random_angle = deg_to_rad(randf_range(-max_angle_offset, max_angle_offset))
	
	targetDirection = direction.rotated(random_angle)

func die():
	queue_free()

func _process(delta: float) -> void:
	up_timer += delta
	scale.x = 1.0 + (LR_BOB *  sin(BOB_SPEED * (up_timer + my_bob_offset)))
	scale.y = 1.0 + (UD_BOB * -sin(BOB_SPEED * (up_timer + my_bob_offset)))

func _physics_process(delta: float) -> void:
	timer -= delta
	if timer <= 0:
		newDirection()
		timer = wander_time
		
	currDirection = currDirection.slerp(targetDirection, turn_speed * delta)
	
	sprite.flip_h = (currDirection.x >= 0.0) == (currDirection.y > 0.0)
	
	velocity = currDirection * SPEED
	move_and_slide()
