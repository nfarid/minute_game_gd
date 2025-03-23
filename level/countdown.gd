
extends Label

signal timeout

@onready var _timer := $Timer


func _process(_delta: float) -> void:
	text = str(_timer.time_left as int)


func _on_timer_timeout() -> void:
	timeout.emit()
