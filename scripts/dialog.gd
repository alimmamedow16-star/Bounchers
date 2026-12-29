@tool
class_name Dialog
extends Act

@export_multiline var phrase: String = ""

@export_tool_button("update_position", "Label")var Start = update_scene

@onready var label : Label = Label.new()

var in_process : bool = false

func update_scene() -> void:
	# Очисти старые сгенерированные узлы, если _ready() их создаёт, чтобы не было дублей
	for child in get_children():
		if !child is Label: continue
		child.queue_free()
	
	request_ready()
	# Принудительно вызываем _ready() на следующем кадре или напрямую, 
	# если узел уже находится в дереве редактора
	_ready()


func _ready() -> void:
	self.add_child(label)
	super()

func _process(delta: float) -> void:
	start()

func start() -> void:
	label.text = phrase
	label.position = -label.size / 2
	if not Engine.is_editor_hint() and !in_process:
		in_process = true
		end_act()
