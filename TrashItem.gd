extends Area2D
## Script de um item de lixo individual.
## Se move da direita para a esquerda até sair da tela ou ser coletado.

@export var trash_type: String = "reciclavel"  # "reciclavel" ou "organico"
@export var speed: float = 300.0

@onready var sprite: Sprite2D = $Sprite2D
@onready var label: Label = get_node_or_null("Label")  # opcional, ex: "🍌" ou "🥫"

# Sprites possíveis para lixo reciclável. Ao spawnar, uma delas é sorteada
# aleatoriamente. Pode arrastar mais imagens aqui no Inspector se quiser.
@export var reciclavel_textures: Array[Texture2D] = [
	preload("res://sprites/garrafa.png"),
	preload("res://sprites/latas.png"),
]

# Sprites possíveis para lixo orgânico (mesma lógica acima).
@export var organico_textures: Array[Texture2D] = [
	preload("res://sprites/resto_comida.png"),
	preload("res://sprites/resto_comida2.png"),
	preload("res://sprites/resto_comida3.png"),
]


func _ready() -> void:
	add_to_group("lixo")
	_setup_visual()


func _setup_visual() -> void:
	if trash_type == "reciclavel" and reciclavel_textures.size() > 0:
		# sorteia uma sprite (garrafa ou latas) e usa a cor original da arte
		var tex: Texture2D = reciclavel_textures[randi() % reciclavel_textures.size()]
		sprite.texture = tex
		sprite.modulate = Color.WHITE
		_fit_sprite_to_size(64.0, tex)
		if label:
			label.visible = false
	elif trash_type == "organico" and organico_textures.size() > 0:
		var tex: Texture2D = organico_textures[randi() % organico_textures.size()]
		sprite.texture = tex
		sprite.modulate = Color.WHITE
		_fit_sprite_to_size(64.0, tex)
		if label:
			label.visible = false
	elif trash_type == "reciclavel":
		sprite.modulate = Color(0.2, 0.5, 1.0)
		if label:
			label.text = "♻️"
	else:
		sprite.modulate = Color(0.4, 0.25, 0.1)
		if label:
			label.text = "🍌"


func _fit_sprite_to_size(target_pixels: float, tex: Texture2D) -> void:
	# garante que todas as sprites de lixo apareçam com tamanho parecido na tela,
	# não importa a resolução original de cada imagem.
	var largest_side = max(tex.get_width(), tex.get_height())
	var s = target_pixels / largest_side
	sprite.scale = Vector2(s, s)


func _process(delta: float) -> void:
	position.x -= speed * delta
	if position.x < -100:
		# Saiu da tela sem ser coletado: perde vida.
		GameManager.lose_life()
		queue_free()


func collect() -> void:
	queue_free()
