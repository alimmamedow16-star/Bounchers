class_name Warnings
extends Node2D

@export_range(0,1,1,"or_greater") var count_blink : int = 1
@export_range(0, 1, 0.0001, "siffix:s") var time_blink : float = 0.1

func _ready() -> void:
	hide()

func start():
	while count_blink > 0:
		
		count_blink -= 1
		
		show()
		await get_tree().create_timer(time_blink / 2).timeout
		hide()
		await get_tree().create_timer(time_blink / 2).timeout
