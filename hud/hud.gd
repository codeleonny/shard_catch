extends CanvasLayer

signal start_game

func update_score(value):
	$MarginContainer/Score.text = str(value)


func _on_button_pressed() -> void:
	start_game.emit()
