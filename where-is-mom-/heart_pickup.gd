extends Area2D

@export var spawn_chance := 0.5   

var _base_y := 0.0
var _time := 0.0

func _ready() -> void:
	# 随机决定这次要不要出现
	if randf() > spawn_chance:
		queue_free()             
		return
	_base_y = position.y

func _process(delta: float) -> void:

	_time += delta
	position.y = _base_y + sin(_time * 3.0) * 2.0

func _on_body_entered(body: Node2D) -> void:
	print("Touched heart: ", body.name)    
	if body.has_method("heal"):
		if body.heal():
			queue_free()
