
extends Area2D

@onready var _animation := $AnimationPlayer
@onready var _sound := $Sound


func _physics_process(delta: float) -> void:
	for player: Player in get_overlapping_bodies():
		assert(player != null)
		var from_centre := player.global_position - global_position
		var normal := from_centre.normalized()
		var dist := from_centre.length()
		assert(dist != 0.0)
		player.position += (normal / dist) * delta * 16384.0


func _on_bounce(body: Node2D) -> void:
	var player : Player = body
	assert(player != null)
	
	var normal := (player.global_position - global_position).normalized()
	var dir := player.velocity.bounce(normal).normalized()
	const SPEED := 30.0 * Constants.BLOCK_LENGTH
	player.velocity = dir * SPEED
	player.is_jumping = true
	
	_animation.play(&"bounce")
	_animation.seek(0.0)
	_sound.play()
