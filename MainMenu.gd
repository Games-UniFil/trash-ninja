extends Control
## Menu principal: explica o jogo e permite iniciar uma partida.

func _on_play_button_pressed() -> void:
	GameManager.reset()  # garante score/vidas zerados ao começar
	get_tree().change_scene_to_file("res://Main.tscn")
