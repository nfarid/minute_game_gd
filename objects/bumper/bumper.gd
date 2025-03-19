
extends Area2D


func _on_bounce(body: Node2D) -> void:
	var player : Player = body
	assert(player != null)
	
	var normal := (player.global_position - global_position).normalized()
	player.velocity = player.velocity.bounce(normal) * 2.0
