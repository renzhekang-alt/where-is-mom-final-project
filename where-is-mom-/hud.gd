extends CanvasLayer


const HEART_FULL := preload("res://assets/others/ui/ui_heart.png")
const HEART_EMPTY := preload("res://assets/others/ui/ui_heart_empty.png")


@onready var _hearts := $Hearts.get_children()

func _ready() -> void:
	update_hearts(3)  


func update_hearts(value: int) -> void:
	for i in _hearts.size():
		
		_hearts[i].texture = HEART_FULL if i < value else HEART_EMPTY

@onready var _food_label := $FoodLabel


func set_food(eaten: int, total: int) -> void:
	_food_label.visible = true
	_food_label.text = "Food: %d / %d" % [eaten, total]
