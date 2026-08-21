extends Node2D
## Spawna itens de lixo em intervalos aleatórios, em pistas aleatórias,
## com tipo (reciclável/orgânico) aleatório. A dificuldade aumenta com o tempo.

@export var lane_positions: Array[float] = [150.0, 300.0, 450.0]
@export var trash_scene: PackedScene  # arraste o TrashItem.tscn aqui no editor
@export var spawn_x: float = 900.0

@export var min_spawn_time: float = 0.6
@export var max_spawn_time: float = 1.5
@export var base_trash_speed: float = 300.0
@export var speed_increase_per_second: float = 4.0

var _elapsed_time: float = 0.0
var _timer: Timer


func _ready() -> void:
	_timer = Timer.new()
	add_child(_timer)
	_timer.one_shot = true
	_timer.timeout.connect(_on_timer_timeout)
	_start_spawn_timer()


func _process(delta: float) -> void:
	_elapsed_time += delta


func _start_spawn_timer() -> void:
	_timer.wait_time = randf_range(min_spawn_time, max_spawn_time)
	_timer.start()


func _on_timer_timeout() -> void:
	_spawn_trash()
	_start_spawn_timer()


func _spawn_trash() -> void:
	if trash_scene == null:
		push_warning("Spawner: 'trash_scene' não foi definido no Inspector!")
		return

	var trash = trash_scene.instantiate()
	var lane_index = randi() % lane_positions.size()

	trash.position = Vector2(spawn_x, lane_positions[lane_index])
	trash.trash_type = "reciclavel" if randi() % 2 == 0 else "organico"
	trash.speed = base_trash_speed + (_elapsed_time * speed_increase_per_second)

	add_child(trash)
