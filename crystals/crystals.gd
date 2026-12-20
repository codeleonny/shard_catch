extends Area2D

var is_falling := false
@export var speed = 150.0 
var bottom_y = 0.0

func _ready():
	scale = Vector2(2, 2)
	modulate.a = 0.0

	var tween := create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, "scale", Vector2.ONE, 0.25)\
		.set_trans(Tween.TRANS_BOUNCE)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "modulate:a", 1.0, 0.2)

func _on_falltimer_timeout() -> void:
	is_falling = true

func _process(delta: float):
	if is_falling:
		position.y += speed * delta
	_crossed()

func _crossed():
	if bottom_y > 0.0 and global_position.y >= bottom_y:
		queue_free()

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		queue_free()
