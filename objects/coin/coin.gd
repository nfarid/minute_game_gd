
extends Area2D

@onready var _sound := $Sound


func _on_collect() -> void:
	monitorable = false
	monitoring = false
	_sound.play()
	await _sound.finished
	queue_free()
