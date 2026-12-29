extends Node

## Очки.
@onready var score : int = 0

signal Score_changed

## Добавляет очков [member score].
func add_score(points : int) -> void:
	score += points
	Score_changed.emit()
## Возвращает очки [member score] в типе int.
func get_score_as_int() -> int:
	return score
## Возвращает очки [member score] в типе String.
func get_score_as_str() -> String:
	return str(score)
