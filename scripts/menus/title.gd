extends Control

var time_out : bool = false
func _ready() -> void:
	await get_tree().create_timer(1.5).timeout
	time_out = true

func _input(event: InputEvent) -> void:
	if time_out and event is InputEventMouseButton:
		queue_free()
