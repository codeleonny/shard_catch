extends Area2D

var is_falling := false
@export var speed = 150.0 

func _on_falltimer_timeout() -> void:
	is_falling = true

func _process(delta: float):
	if is_falling:
		position.y += speed * delta
	
