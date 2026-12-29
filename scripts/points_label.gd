extends Label

func _ready() -> void:
	Score.connect("Score_changed", Score_changed)

## Cчёт изменяется.
func Score_changed():
	self.text = Score.get_score_as_str()
