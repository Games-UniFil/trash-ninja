extends Node
## AUTOLOAD (Singleton). Gerencia pontuação, vidas e estado do jogo.
## Configure em: Project > Project Settings > Autoload
## Nome: GameManager  |  Caminho: res://GameManager.gd

signal score_changed(new_score: int)
signal lives_changed(new_lives: int)
signal game_over

var score: int = 0
var lives: int = 3
var max_lives: int = 3
var is_game_over: bool = false


func add_score(amount: int) -> void:
	if is_game_over:
		return
	score += amount
	score_changed.emit(score)


func lose_life() -> void:
	if is_game_over:
		return
	lives -= 1
	lives_changed.emit(lives)
	if lives <= 0:
		_trigger_game_over()


func _trigger_game_over() -> void:
	is_game_over = true
	game_over.emit()
	get_tree().paused = true


func reset() -> void:
	score = 0
	lives = max_lives
	is_game_over = false
	get_tree().paused = false
	score_changed.emit(score)
	lives_changed.emit(lives)
