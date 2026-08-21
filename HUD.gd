extends CanvasLayer
## HUD simples: mostra pontuação e vidas, e uma tela de Game Over.

@onready var score_label: Label = $ScoreLabel
@onready var lives_label: Label = $LivesLabel
@onready var game_over_panel: Control = $GameOverPanel


func _ready() -> void:
	game_over_panel.visible = false

	GameManager.score_changed.connect(_on_score_changed)
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.game_over.connect(_on_game_over)

	_on_score_changed(GameManager.score)
	_on_lives_changed(GameManager.lives)


func _on_score_changed(new_score: int) -> void:
	score_label.text = "Pontos: %d" % new_score


func _on_lives_changed(new_lives: int) -> void:
	lives_label.text = "Vidas: %d" % new_lives


func _on_game_over() -> void:
	game_over_panel.visible = true


func _on_restart_button_pressed() -> void:
	GameManager.reset()
	get_tree().reload_current_scene()


func _on_menu_button_pressed() -> void:
	GameManager.reset()
	get_tree().paused = false
	get_tree().change_scene_to_file("res://MainMenu.tscn")
