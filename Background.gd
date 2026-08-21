extends Sprite2D

@export var points_per_stage: int = 250

@export var stage_textures: Array[Texture2D] = [
	preload("res://sprites/background.png"),
	preload("res://sprites/bg_part2.png"),
	preload("res://sprites/bg_part3.png"),
	preload("res://sprites/bg_final.png"),
]

var current_stage: int = -1


func _ready() -> void:
	GameManager.score_changed.connect(_on_score_changed)
	get_viewport().size_changed.connect(_on_viewport_resized)
	position = get_viewport_rect().size / 2.0
	_apply_stage(0)


func _on_viewport_resized() -> void:
	position = get_viewport_rect().size / 2.0
	if current_stage >= 0:
		_apply_stage(current_stage)


func _on_score_changed(new_score: int) -> void:
	var stage: int = mini(new_score / points_per_stage, stage_textures.size() - 1)
	if stage != current_stage:
		_apply_stage(stage)


func _apply_stage(stage: int) -> void:
	current_stage = stage
	var tex: Texture2D = stage_textures[stage]
	texture = tex

	var viewport_size: Vector2 = get_viewport_rect().size
	var tex_size: Vector2 = tex.get_size()
	var s: float = max(viewport_size.x / tex_size.x, viewport_size.y / tex_size.y)
	scale = Vector2(s, s)
