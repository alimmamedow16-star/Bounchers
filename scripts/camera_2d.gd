extends Camera2D

# Насколько быстро затухает тряска (больше = быстрее)
@export var decay: float = 5.0 
# Максимальное смещение в пикселях
@export var max_offset: Vector2 = Vector2(30, 30) 

var trauma: float = 0.0 # Текущая сила тряски (от 0.0 до 1.0)

func _process(delta: float) -> void:
	if trauma > 0:
		# Плавно уменьшаем силу тряски
		trauma = max(trauma - decay * delta, 0.0)
		shake()
	else:
		# Возвращаем камеру точно в центр
		offset = Vector2.ZERO

func shake() -> void:
	# Возводим в квадрат или куб — так затухание выглядит гораздо естественнее
	var amount = pow(trauma, 2) 
	offset.x = max_offset.x * amount * randf_range(-1.0, 1.0)
	offset.y = max_offset.y * amount * randf_range(-1.0, 1.0)

# Вызывайте этот метод из других скриптов (например, add_trauma(0.5))
func add_trauma(amount: float) -> void:
	trauma = min(trauma + amount, 1.0)
