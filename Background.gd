extends Sprite2D
## Troca o background do jogo progressivamente conforme a pontuação sobe.
## A cada X pontos (points_per_stage), avança para a próxima imagem,
## que vai ficando mais colorida/viva.

@export var points_per_stage: int = 250

@export var stage_textures: Array[Texture2D] = [
	preload("res://sprites/background.png"),   # parte 1: preto e branco (noturno)
	preload("res://sprites/bg_part2.png"),     # parte 2
	preload("res://sprites/bg_part3.png"),     # parte 3
	preload("res://sprites/bg_final.png"),     # parte 4: totalmente colorida
]

var current_stage: int = -1
var viewport_size := Vector2(1152, 648)


func _ready() -> void:
	GameManager.score_changed.connect(_on_score_changed)
	position = viewport_size / 2.0
	_apply_stage(0)


func _on_score_changed(new_score: int) -> void:
	var stage: int = mini(new_score / points_per_stage, stage_textures.size() - 1)
	if stage != current_stage:
		_apply_stage(stage)


func _apply_stage(stage: int) -> void:
	current_stage = stage
	var tex: Texture2D = stage_textures[stage]
	texture = tex

	# calcula a escala pra imagem cobrir a tela inteira (igual "keep aspect covered"),
	# não importa a resolução/proporção de cada arte.
	var tex_size: Vector2 = tex.get_size()
	var s: float = max(viewport_size.x / tex_size.x, viewport_size.y / tex_size.y)
	scale = Vector2(s, s)
