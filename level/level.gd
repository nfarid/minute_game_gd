
extends Node2D


func _on_player_died() -> void:
	get_tree().reload_current_scene()
