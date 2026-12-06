extends Node2D

@onready var _player := $Player
@onready var _turtle := $Turtle
@onready var _dialog := $DialogBox
@onready var _exit := $Exit


var _grow_lines: Array[String] = [
	"Your front legs are tingling...",
	"You grew FRONT LEGS!",
	"Double-tap to JUMP. You can't get hurt in the air!",
]

func _ready() -> void:
	_turtle.talked.connect(_on_turtle_talked)
	_dialog.finished.connect(_on_dialog_finished)


func _on_turtle_talked() -> void:
	var all_lines: Array[String] = []
	all_lines.append_array(_turtle.lines)
	all_lines.append_array(_grow_lines)
	_player.can_move = false
	_dialog.show_lines(all_lines)


func _on_dialog_finished() -> void:
	_player.can_move = true
	_player.grow_front_legs()
	_exit.open()
