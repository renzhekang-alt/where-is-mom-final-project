extends Area2D

signal eaten             

func _ready() -> void:
	add_to_group("food")                   
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		eaten.emit()
		queue_free()
