extends Node2D
@export var gem_scene: PackedScene
@export var spawn_markers: Array = []
@export var bounds_control: Control
@export var base_half_width := 32.0
@export var base_half_length := 24.0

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
	
	g.global_position = marker.global_position
	add_child(g)

func _on_timer_timeout() -> void:
	spawn_crystal()
	
func _clamp_to_bounds() -> void:
	if bounds_control == null:
		return
	
	

	

	

		
