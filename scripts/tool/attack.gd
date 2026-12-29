@tool
## Атака мячями.[br]
## Нужен для запуска дочерних [Ball].
class_name Attack
extends Node2D


## Сколько времени пройдёт до следующей атакаки.
@export_range(0.0, 1.0, 0.001, "hide_control", "or_greater", "suffix:s") var attack_timer : float = 1.0
## Во время целится старта на игрока.
@export var target_player : bool = false


@export_category("Debug")
## Флаг чтобы запустить атаку сразу после старта сцены.
@export var test_start : bool = false


func _ready() -> void:
	if test_start and !Engine.is_editor_hint(): start()


## Запускает все дочернии [Ball].
func start() -> void:
	if !get_children(): return
	
	var balls : Array[Ball]
	
	if target_player: self.global_position = Global.player_global_position
	
	for c in get_children():
		if c is Ball: balls.append(c)
	
	for ball in balls:
		ball.launch()
	
	if test_start : return
	await get_tree().create_timer(attack_timer).timeout
	var parent : Node2D = get_parent()
	if parent is Timeline_attacks:
		parent = parent as Timeline_attacks
		parent.next_attack()

func start_warning():
	var warnings : Array[Warnings]
	
	for c in get_children():
		if c is Warnings: warnings.append(c)
	
	if warnings.is_empty(): return
	
	for warn in warnings:
		warn.start()
