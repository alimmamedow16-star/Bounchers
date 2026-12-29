## Атака мячями.[br]
## Нужен для запуска дочерних [Ball].
class_name Attack
extends Act

## Во время целится старта на игрока.
@export var target_player : bool = false

func start() -> void:
	if get_children():
		
		var balls : Array[Ball]
		
		if target_player: self.global_position = Global.player_global_position
		
		for c in get_children():
			if c is Ball: balls.append(c)
		
		for ball in balls:
			ball.launch()
	
	if test_start : return
	
	end_act()

func start_warning():
	var warnings : Array[Warnings]
	
	for c in get_children():
		if c is Warnings: warnings.append(c)
	
	if warnings.is_empty(): return
	
	for warn in warnings:
		warn.start()
