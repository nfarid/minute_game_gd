
extends Label

var _time_left := 60.0


func _physics_process(delta: float) -> void:
	_time_left -= delta
	text = str(_time_left as int)
