extends Node2D

@onready var _player := $Player
@onready var _dialog := $DialogBox
@onready var _toad := $Toad
@onready var _newt := $Newt
@onready var _mother := $Mother

# 开场提示：提醒玩家三条线索
var _intro_lines: Array[String] = [
	"This must be the last pond. Mom has to be here!",
	"Remember the clues: BIG EYES, a WHITE BELLY, and FOUR LEGS.",
]

var _speaker: Area2D = null   

func _ready() -> void:

	for animal in [_toad, _newt, _mother]:
		animal.talked.connect(_on_animal_talked.bind(animal))
	_dialog.finished.connect(_on_dialog_finished)

	_player.can_move = false
	_dialog.show_lines(_intro_lines)

func _on_animal_talked(animal: Area2D) -> void:
	_speaker = animal
	_player.can_move = false
	_dialog.show_lines(animal.lines)

func _on_dialog_finished() -> void:
	_player.can_move = true
	if _speaker == null:
		return                          
	if _speaker == _mother:
		
		get_tree().call_deferred("change_scene_to_file", "res://scenes/ending.tscn")
	else:
		_speaker.rearm()               
		_speaker = null
