extends Node2D

@onready var _player := $Player
@onready var _goldfish := $Goldfish
@onready var _dialog := $DialogBox
@onready var _exit := $Exit
@onready var _hud := $HUD


var _full_lines: Array[String] = [
	"That's enough food!",
	"Bring it back to Goldfish.",
]


var _grow_lines: Array[String] = [
	"You feel something strange...",
	"You grew BACK LEGS!",
	"Double-tap to DASH. Dash through the rapids!",
]

var _food_total := 0
var _food_eaten := 0
var _after_dialog := ""  
func _ready() -> void:
	var foods := get_tree().get_nodes_in_group("food")
	_food_total = foods.size()
	for food in foods:
		food.eaten.connect(_on_food_eaten)
	_hud.set_food(0, _food_total)

	_goldfish.talked.connect(_on_goldfish_talked)
	_dialog.finished.connect(_on_dialog_finished)

func _on_food_eaten() -> void:
	_food_eaten += 1
	_hud.set_food(_food_eaten, _food_total)
	if _food_eaten == _food_total:
		_start_dialog(_full_lines, "")        

func _on_goldfish_talked() -> void:
	if _food_eaten < _food_total:
	
		_start_dialog(_goldfish.lines, "ask")
	else:
		
		var all_lines: Array[String] = []
		all_lines.append_array(_goldfish.lines_after)
		all_lines.append_array(_grow_lines)
		_start_dialog(all_lines, "grow")


func _start_dialog(lines: Array[String], after: String) -> void:
	_after_dialog = after
	_player.can_move = false
	_dialog.show_lines(lines)

func _on_dialog_finished() -> void:
	_player.can_move = true
	if _after_dialog == "ask":
		_goldfish.rearm()          
	elif _after_dialog == "grow":
		_player.grow_legs()       
		_exit.open()               
