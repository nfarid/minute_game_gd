
extends Area2D

@onready var _sound := $Sound


func _on_collect() -> void:
	set_deferred("monitoring", false)
	set_deferred("monitoring", false)
	_sound.play()
	await _sound.finished
	queue_free()
