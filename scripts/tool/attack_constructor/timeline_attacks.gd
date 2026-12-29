@tool
extends Node2D
class_name Timeline_attacks

@export var music : AudioStreamMP3 

var attacks : Array[Attack] = []
var current_attack : int = 0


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
		if c is Attack: 
			attacks.append(c)
	
			c.hide()
	next_attack()

func next_attack():
	if attacks.size() - 1 < current_attack: return
	var attack = attacks[current_attack]
	attack.start()
	attack.show()
	attack.start_warning()
	print(current_attack)
	
	current_attack += 1
