
extends Control


func _ready() -> void:
	if OS.get_name() == &"Web":
		$VBoxContainer/QuitButton.visible = false

func _on_credits_button_pressed() -> void:
	get_tree().change_scene_to_file(&"uid://xuo2qsd7my7c")


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file(&"uid://s70ar3a7hq5c")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
