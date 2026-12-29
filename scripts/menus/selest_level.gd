extends Control

## Сцены уровней.
@onready var level_scene : Dictionary[int, PackedScene] = {
	1: preload("res://scenes/levels/level_1.tscn"),
	2: preload("res://scenes/levels/level_2.tscn"),
	3: preload("res://scenes/levels/level_3.tscn"),
	4: preload("res://scenes/levels/level_4.tscn")
}
## Карточки с уровнями.
@onready var levels_cards : Dictionary[int, Control] = {
	1: get_node("Control/Cards/Card"),
	2: get_node("Control/Cards/Card2"),
	3: get_node("Control/Cards/Card3"),
	4: get_node("Control/Cards/Card4")
}
## Текущий выбранный уровень.
var current_level : int = 1


func _ready() -> void:
	update()
	hide()


#region Кнопки
## Меняет уровень на приведущий.
func _on_previous_level_pressed() -> void:
	current_level -= 1
	update()


## Меняет уровень на следующий.
func _on_next_level_pressed() -> void:
	current_level += 1
	update()


## Запускает выбранный уровень.
func _on_start_pressed() -> void:
	get_tree().change_scene_to_packed(level_scene[current_level])
#endregion


## Проверяет не вышел ли за границу номер текущего уровня.[br]
## Скрывает все ноды ([member levels]) методом [method CanvasItem.hide],
## а затем показывает текущий уровень ([member current_level]) показывает методом [method CanvasItem.show].
func update():
	# Проверяет границы.
	if   current_level < 1: current_level = 1
	elif current_level > 4: current_level = 4
	
	# Скрывает.
	for i in levels_cards:
		levels_cards[i].hide()
	
	# Показывает.
	levels_cards[current_level].show()
