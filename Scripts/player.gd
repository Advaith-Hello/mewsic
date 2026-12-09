extends CharacterBody2D

const BULLET = preload("uid://cmlr5xmnev6ed")

const MOVE_SPEED   = 500.0
const RECOIL_SPEED = 200.0

var curr_speed = MOVE_SPEED

var recoil_timer = 0.0
var recoil_cooldown = 0.2

var move_dir = Vector2.RIGHT


func _physics_process(delta: float) -> void:
	recoil_timer -= delta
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
	
	if Input.is_action_just_pressed("ui_accept"):
		var bullet = BULLET.instantiate()
		bullet.global_position = global_position
		bullet.input_vel = velocity
		bullet.input_dir = move_dir
		recoil_timer = recoil_cooldown
		curr_speed = RECOIL_SPEED
		get_tree().root.add_child(bullet)

	move_and_slide()
