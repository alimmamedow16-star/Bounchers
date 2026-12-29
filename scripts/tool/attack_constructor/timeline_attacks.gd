extends Node2D
## Управляет порядком действий [act].
class_name Timeline_acts

## Музыка играющая на сцене.
@export var music : AudioStreamMP3 

## Все действия в массиве.
var acts : Array[Act] = []
## Текущего id действия.
var current_act : int = 0


func _ready() -> void:
	if !get_children() or Engine.is_editor_hint(): return
	
	if music != null:
		var audio_player : AudioStreamPlayer = AudioStreamPlayer.new() as AudioStreamPlayer
		audio_player.stream = music
		self.add_child(audio_player)
		audio_player.volume_db = -80.0
		audio_player.play()
		
		var tween := create_tween()
		tween.tween_property(audio_player, "volume_db", -10.0, 1.5)
	
	for c in get_children():
		if c is Act: 
			acts.append(c)
	
			c.hide()
	next_act()


## Запускает следущее действие.
func next_act():
	if acts.size() - 1 < current_act: return
	var act = acts[current_act]
	act.start()
	act.show()
	if act.has_method("start_warning"): act.start_warning()
	print(current_act)
	
	current_act += 1
