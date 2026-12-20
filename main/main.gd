extends Node2D
@export var gem_scene: PackedScene
@export var spawn_markers: Array = []
@export var bounds_control: Control
@export var base_half_width := 32.0
@export var base_half_length := 24.0
@export var teleport_dist := 64.0
@export var player_margin := 32.0

@onready var player: Node2D = $basket

var level = 1

@onready var spawnpoints = $SpawnMarkers

func _ready() -> void:
	if spawn_markers.is_empty() and spawnpoints != null:
		for child in spawnpoints.get_children():
			if child is Marker2D:
				spawn_markers.append(child)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_clamp_to_bounds()

func spawn_crystal():
	if gem_scene == null and spawn_markers.is_empty():
		return
	var marker: Marker2D = spawn_markers.pick_random()
	var g = gem_scene.instantiate()
	var bound = $Boundary.get_global_rect()
	g.bottom_y = bound.end.y -16.0
	
	g.global_position = marker.global_position
	add_child(g)

func _on_timer_timeout() -> void:
	spawn_crystal()
	
func _clamp_to_bounds() -> void:
	if bounds_control == null:
		return
		
func _teleport_player(direction: Vector2) -> void:
	if player == null:
		return
	var target := player.global_position + direction.normalized() * teleport_dist
	var bound = $Boundary.get_global_rect()
	#target.x = clamp(target.x, bound.position.x + player_margin, bound.end.x - player_margin)
	#target.y = clamp(target.y, bound.position.y + player_margin, bound.end.y - player_margin)
	player.global_position = target
	
func _on_left_pressed() -> void:
	_teleport_player(Vector2.LEFT)

func _on_down_pressed() -> void:
	_teleport_player(Vector2.DOWN)

func _on_right_pressed() -> void:
	_teleport_player(Vector2.RIGHT)
	
func _on_up_pressed() -> void:
	_teleport_player(Vector2.UP)
