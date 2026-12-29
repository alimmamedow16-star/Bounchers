@tool
## Мяч.
class_name Ball
extends CharacterBody2D

#region Внутренние ноды.
## Текстура мяча.
const BALL_WHITE_PLASEHOLDER = preload("uid://c1dvrhrh18gol")

## Луч в сторону полёта.
@onready var ray : RayCast2D = RayCast2D.new()
## Маркер, нужен для направления полёта.
@onready var target : Marker2D = Marker2D.new()
## Коллайдер.
@onready var collider : CollisionShape2D = CollisionShape2D.new()
## Тело коллайдера.
@onready var shape : CircleShape2D = CircleShape2D.new()
## Спрайт.
@onready var sprite : Sprite2D = Sprite2D.new()
#endregion

## Скорость мяча.
@export var speed : float = 100.0
## Сколько времени пройдёт после запуска что бы мяч полетел.
@export_range(0.0, 1.0, 0.001, "hide_control", "or_greater", "suffix:s") var attack_timer : float = 0.0
## Направление в сторону маркера.
@onready var dir : Vector2 = self.global_position.direction_to(target.global_position)

func _ready() -> void:
	self.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	set_children()
	set_collision()

## Ожидание времени [member attack_timer].
func wait() -> void:
	if attack_timer == 0.0: return 
	await get_tree().create_timer(attack_timer).timeout
	return 

## Установка слоёв коллизии.
func set_collision() -> void:
	set_collision_layer_value(1,false)
	set_collision_mask_value(1,false)
	
	set_collision_layer_value(2,true)
	set_collision_mask_value(2,false)

## Добавление детей.
func set_children() -> void:
	## Длина луча.
	var VF : Vector2 = Vector2(0, -35)
	
	self.add_child(ray)
	ray.target_position = VF
	
	self.add_child(target)
	target.position = VF
	
	self.add_child(collider)
	shape.radius = 8
	collider.shape = shape
	
	self.add_child(sprite)
	sprite.texture = BALL_WHITE_PLASEHOLDER

## Запуск мяча.
func launch() -> void:
	await wait()
	dir = self.global_position.direction_to(target.global_position)
	velocity = Vector2(dir * speed)


@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	
	move_and_slide()
