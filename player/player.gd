
class_name Player
extends CharacterBody2D

signal died

var _coyote := 0.0
var _is_jumping := false
var _jump_buffer := 0.0
var _p_meter := 0.0

@onready var _death_sound := $DeathSound


static func _jump_speed_b(x_spd_b : float) -> float:
	# Note speed is in blocks per second
	if x_spd_b < 1.875:
		return 18.046875
	elif x_spd_b < 3.75:
		return 18.515625
	elif x_spd_b < 5.625:
		return 19.21875
	elif x_spd_b < 7.5:
		return 19.6875
	elif x_spd_b < 9.375:
		return 20.390625
	elif x_spd_b < 11.25:
		return 20.859375
	else:
		return 21.5625


func _physics_process(delta: float) -> void:
	# Constants
	const RUN_SPEED := 8.4375 * Constants.BLOCK_LENGTH
	const SPRINT_SPEED := 11.25 * Constants.BLOCK_LENGTH
	const ACCEL := 21.09375 * Constants.BLOCK_LENGTH
	const SLOWING_DECEL := 14.0625 * Constants.BLOCK_LENGTH
	const SKID_RUN_DECEL := 70.3125 * Constants.BLOCK_LENGTH
	const GRAVITY_JUMP := 42.1875 * Constants.BLOCK_LENGTH
	const GRAVITY_FALL := 84.375 * Constants.BLOCK_LENGTH
	const MAX_FALL_SPEED := 15.0 * Constants.BLOCK_LENGTH
	const MAX_JUMP_BUFFER := 0.09375
	const MAX_COYOTE_TIME := 0.09375
	const P_METER_INC := 30.0
	const P_METER_DEC := 15.0
	const P_METER_MAX := 28.0

	# Input
	var in_dir := signf(Input.get_axis(&"left", &"right") ) as int

	# State
	var cur_dir := signf(velocity.x) as int

	# P-meter
	if is_on_floor():
		var dp = P_METER_INC if absf(velocity.x) >= RUN_SPEED else P_METER_DEC
		_p_meter = clampf(_p_meter + dp * delta, 0.0, P_METER_MAX)

	# Horizontal movement
	if in_dir == 0.0: # Stops moving
		velocity.x = move_toward(velocity.x, 0.0, SLOWING_DECEL * delta)
	elif in_dir == cur_dir or cur_dir == 0.0: # Moving forward
		var max_spd := RUN_SPEED if _p_meter < P_METER_MAX else SPRINT_SPEED
		var max_vel_x := in_dir * max_spd
		var dx = ACCEL * delta
		velocity.x = move_toward(velocity.x, max_vel_x, dx)
	else: # Moving backward
		var skid_decel := SKID_RUN_DECEL
		velocity.x -= cur_dir * skid_decel * delta

	# Jumping
	_jump_buffer -= delta
	_coyote -= delta
	if Input.is_action_just_pressed(&"jump"):
		_jump_buffer = MAX_JUMP_BUFFER
	if is_on_floor():
		_coyote = MAX_COYOTE_TIME

	if _coyote >= 0.0 and _jump_buffer >= 0.0:
		_coyote = 0.0
		_jump_buffer = 0.0
		_is_jumping = true
		var x_spd_b := absf(velocity.x) / Constants.BLOCK_LENGTH
		var jump_spd = _jump_speed_b(x_spd_b) * Constants.BLOCK_LENGTH
		velocity.y = -jump_spd
	elif is_on_floor() or Input.is_action_just_released(&"jump"):
		_is_jumping = false

	# Gravity
	var gravity := GRAVITY_JUMP if _is_jumping else GRAVITY_FALL
	velocity.y = minf(velocity.y + gravity * delta, MAX_FALL_SPEED)

	move_and_slide()


func _on_dies() -> void:
	_death_sound.play()
	await _death_sound.finished
	died.emit()
