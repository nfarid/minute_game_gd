
extends Area2D

signal end_level

@onready var sfx := $AudioStreamPlayer

func _on_collected(_body: Node2D) -> void:
	sfx.play()
	await sfx.finished
	end_level.emit()
	queue_free()
