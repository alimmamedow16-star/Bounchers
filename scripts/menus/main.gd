extends Control

@onready var settings: Control = $Settings
@onready var difficulty_settings: Control = $Difficulty_settings
@onready var selest_level: Control = $Selest_level


var current_menu: Control

func set_current_menu(menu : Control):
	if current_menu:
		current_menu.hide()
	
	if menu == current_menu:
		current_menu = null
		return
	
	menu.show()
	
	current_menu = menu


#region Кнопки main
func _on_level_selest_pressed() -> void:
	set_current_menu(selest_level)


func _on_arcade_pressed() -> void:
	pass # Replace with function body.


func _on_options_pressed() -> void:
	set_current_menu(settings)


func _on_quit_pressed() -> void:
	get_tree().quit()
#endregion


#region Выбор сложности для Arcade
func _on_difficulty_button_pressed() -> void:
	pass # Replace with function body.


func _on_difficulty_button_2_pressed() -> void:
	pass # Replace with function body.


func _on_difficulty_button_3_pressed() -> void:
	pass # Replace with function body.


func _on_difficulty_button_4_pressed() -> void:
	pass # Replace with function body.
#endregion
