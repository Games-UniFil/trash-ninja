extends Area2D
## Script do Ninja (jogador).
## O ninja fica fixo no eixo X e troca entre 3 "pistas" no eixo Y.
## Ele também alterna o tipo de lixeira que está carregando.

# Posições Y das 3 pistas (ajuste conforme o tamanho da sua tela)
@export var lane_positions: Array[float] = [150.0, 300.0, 450.0]
@export var lane_change_speed: float = 12.0

var current_lane: int = 1
var current_bin_type: String = "reciclavel"  # "reciclavel" ou "organico"
var is_dead: bool = false

@onready var sprite: AnimatedSprite2D = $Sprite2D
@onready var bin_sprite: Sprite2D = $BinSprite
@onready var bin_label: Label = get_node_or_null("BinLabel")  # opcional

# Texturas da lixeira que o ninja carrega. Pode trocar por arte própria
# arrastando outro arquivo no Inspector (campos exportados abaixo).
@export var bin_texture_reciclavel: Texture2D = preload("res://sprites/bin_reciclavel.png")
@export var bin_texture_organico: Texture2D = preload("res://sprites/bin_organico.png")


func _ready() -> void:
	position.y = lane_positions[current_lane]
	area_entered.connect(_on_area_entered)
	GameManager.game_over.connect(_on_game_over)
	_update_bin_visual()
	sprite.play("walk")  # começa o loop de animação de correr


func _process(delta: float) -> void:
	if is_dead:
		return
	_handle_lane_input()
	_handle_bin_toggle()
	# Movimento suave entre as pistas
	position.y = lerp(position.y, lane_positions[current_lane], lane_change_speed * delta)


func _handle_lane_input() -> void:
	if Input.is_action_just_pressed("ui_up") and current_lane > 0:
		current_lane -= 1
	elif Input.is_action_just_pressed("ui_down") and current_lane < lane_positions.size() - 1:
		current_lane += 1


func _handle_bin_toggle() -> void:
	# Precisa criar essa ação no Input Map (Project > Project Settings > Input Map)
	# Sugestão: tecla Espaço
	if Input.is_action_just_pressed("toggle_bin"):
		current_bin_type = "organico" if current_bin_type == "reciclavel" else "reciclavel"
		_update_bin_visual()


func _update_bin_visual() -> void:
	if current_bin_type == "reciclavel":
		bin_sprite.texture = bin_texture_reciclavel
	else:
		bin_sprite.texture = bin_texture_organico

	if bin_label:
		bin_label.text = "Lixeira: %s" % current_bin_type.capitalize()


func _on_area_entered(area: Area2D) -> void:
	if is_dead or not area.is_in_group("lixo"):
		return

	if area.trash_type == current_bin_type:
		GameManager.add_score(10)
	else:
		GameManager.lose_life()

	area.collect()


func _on_game_over() -> void:
	# Troca para a pose de derrota assim que as vidas acabam
	# (isso roda antes da árvore pausar, então o quadro fica visível congelado).
	is_dead = true
	bin_sprite.visible = false
	sprite.play("dead")
