extends Node2D

@export var gem_scene: PackedScene
@export var spawn_markers: Array = []
@export var bounds_control: Control
@export var base_half_width := 32.0
@export var base_half_length := 24.0
@export var teleport_dist := 64.0
@export var player_margin := 32.0

@onready var player: Node2D = $basket
@onready var spawnpoints = $SpawnMarkers

var score := 0

func _ready() -> void:
	if spawn_markers.is_empty() and spawnpoints != null:
		for child in spawnpoints.get_children():
			if child is Marker2D:
				spawn_markers.append(child)
	$HUD/MarginContainer.global_position = $ScorePos.global_position
	$basket.hide()
func new_game():
	$basket.hide()
		
func _process(delta: float) -> void:
	pass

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
	
func _teleport_player(direction: Vector2) -> void:
	if player == null:
		return
	var target := player.global_position + direction.normalized() * teleport_dist
	var bound = $Boundary.get_global_rect()
	target.x = clamp(target.x, bound.position.x + player_margin, bound.end.x - player_margin)
	target.y = clamp(target.y, bound.position.y + player_margin, bound.end.y - player_margin)
	player.global_position = target
	
func _on_basket_area_entered(area: Area2D) -> void:
		if area.is_in_group("gem1"):
			score += 1.0
			$HUD.update_score(score)
	
func _on_hud_start_game() -> void:
	$HUD/Message.hide()
	$HUD/Button.hide()
	$basket.show()
