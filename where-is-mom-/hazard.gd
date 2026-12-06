extends Area2D


@export var move_offset := Vector2.ZERO   
@export var speed := 40.0               
@export var spin_speed := 0.0            
var _start := Vector2.ZERO    
var _going_out := true        

func _ready() -> void:
	_start = position        

func _physics_process(delta: float) -> void:
	rotation += spin_speed * delta         
	if move_offset == Vector2.ZERO:
		return                              

	var target: Vector2 = _start + move_offset if _going_out else _start
	position = position.move_toward(target, speed * delta)

	if position.distance_to(target) < 0.5:
		_going_out = not _going_out


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("hit"):
		body.hit(global_position)
