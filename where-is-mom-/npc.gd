extends Area2D

signal talked          

@export var lines: Array[String] = []       
@export var lines_after: Array[String] = []  

var _done := false       

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if _done or body.name != "Player":
		return
	_done = true
	talked.emit()


func rearm() -> void:
	_done = false
