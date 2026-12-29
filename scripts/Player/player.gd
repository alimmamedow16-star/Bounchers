extends CharacterBody2D

## Скорость.
var speed : float = 150.0
## Время неуязвимости.
var invulnerability_time : float = 1.0
## Если false то игрок становится неуязвимым.
var can_get_damage : bool = true
## Здоровье.
var health : int = 5

## [AnimatedSprite2D] игрока.
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
## [Area2D] получения урона.
@onready var area : Area2D = $Get_damage_area
## [Camera2D] игрока.
@onready var camera: Camera2D = $Node/Camera2D


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		pass


func _physics_process(delta: float) -> void:
	Global.player_global_position = self.global_position
	
	## Направление в котором идёт игрок.
	var dir : Vector2 = Input.get_vector("left","right","up","down")
	
	velocity = dir * speed
	look_at(global_position + dir)
	
	if velocity != Vector2.ZERO: animated_sprite.play("run")
	else: animated_sprite.play("default")
	
	move_and_slide()


func invulnerability_timer() -> void:
	can_get_damage = false
	await get_tree().create_timer(invulnerability_time).timeout
	can_get_damage = true


## Получение урона.
func get_damage(body : Node2D) -> void:
	if !can_get_damage: return
	if !body is Ball: return
	invulnerability_timer()
	health -= 1
	if health <= 0: death()
	Engine.time_scale = 0.001
	# Аргументы: (время, process_always, process_in_physics, ignore_time_scale)
	await get_tree().create_timer(0.1, true, false, true).timeout
	Engine.time_scale = 1.0
	camera.add_trauma(0.8)



func death() -> void:
	pass
