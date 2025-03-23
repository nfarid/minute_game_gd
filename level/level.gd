
extends Node2D

var _all_coins_collected := false

@onready var _coin_tilemap := $Coins
@onready var _player = $Player


func _process(_delta: float) -> void:
	if _coin_tilemap.get_child_count() <= 0:
		_all_coins_collected = true


func _on_player_died() -> void:
	get_tree().reload_current_scene()


func _on_goal_end_level() -> void:
	get_tree().change_scene_to_file(&"uid://c5h1vohj0nbjo")


func _on_countdown_timeout() -> void:
	_player.dies()
