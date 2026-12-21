extends Area2D
@export var boundary_border : Control
@export var player: Node2D
@export var reticle: Node2D
@export var boundary: Control
@export var teleport_dist := 64.0
@export var margin := 32.0
@export var cooldown := 0.8

var aim_dir := Vector2.ZERO
var can_teleport := true
var screensize
var velocity = Vector2.ZERO
var speed = 300

enum State {Idle, Aiming, Cooldown}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screensize = get_viewport_rect().size
	if boundary_border:
		position = boundary_border.get_global_rect().get_center()

func _process(delta: float) -> void:
	velocity = Input.get_vector("left", "right", "up", "down")
	global_position += velocity * speed * delta
	_clamp_to_borders()
	
func _clamp_to_borders() -> void:
	if boundary_border == null:
		return
	var bound := boundary_border.get_global_rect()
	global_position.x = clamp(global_position.x, bound.position.x+32, bound.end.x-32)
	global_position.y = clamp(global_position.y, bound.position.y+32, bound.end.y-32)
	
