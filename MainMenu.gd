extends Control

func _on_play_button_pressed() -> void:
	GameManager.reset()
	get_tree().change_scene_to_file("res://Main.tscn")
