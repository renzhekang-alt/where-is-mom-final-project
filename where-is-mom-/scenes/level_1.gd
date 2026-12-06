extends Node2D

@onready var _player := $Player
@onready var _shrimp := $Shrimp
@onready var _dialog := $DialogBox
@onready var _exit := $Exit

func _ready() -> void:
	_shrimp.talked.connect(_on_shrimp_talked)
	_dialog.finished.connect(_on_dialog_finished)


func _on_shrimp_talked() -> void:
	_player.can_move = false
	_dialog.show_lines(_shrimp.lines)


func _on_dialog_finished() -> void:
	_player.can_move = true
	_exit.open()
