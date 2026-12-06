extends CanvasLayer

signal finished         

var _lines: Array[String] = []   
var _index := 0                 

@onready var _text := $Panel/Text

func _ready() -> void:
	hide()              

func show_lines(lines: Array[String]) -> void:
	_lines = lines
	_index = 0
	_text.text = _lines[_index]
	show()


func _input(event: InputEvent) -> void:
	if not visible:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		get_viewport().set_input_as_handled()  
		_index += 1
		if _index < _lines.size():
			_text.text = _lines[_index]        
		else:
			hide()                              
			finished.emit()
