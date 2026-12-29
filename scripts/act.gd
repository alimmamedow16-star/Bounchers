## Класс для действий в [Timeline_attacks].
class_name Act
extends Node2D

## Сколько времени пройдёт до следующей атакаки.
@export_range(0.0, 1.0, 0.001, "hide_control", "or_greater", "suffix:s") var attack_timer : float = 1.0

@export_category("Debug")
## Флаг для старта сразу после запуска сцены.[br]
## [b][color=red]Только для отладки.[/color][/b]
@export var test_start : bool = false

func _ready() -> void:
	if test_start and !Engine.is_editor_hint(): start()


## Старт [Act].
func start() -> void:
	end_act()


## Конец [Act].
func end_act():
	if test_start : return
	await get_tree().create_timer(attack_timer).timeout
	var parent : Node2D = get_parent()
	if parent is Timeline_acts:
		parent = parent as Timeline_acts
		parent.next_act()
		await get_tree().create_timer(1.0).timeout
		queue_free()
