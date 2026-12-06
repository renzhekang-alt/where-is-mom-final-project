extends Area2D

@export var push := Vector2(0, 120)   

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	$Sprite.region_rect.position -= push * 0.5 * delta

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		body.current_push = push

func _on_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		body.current_push = Vector2.ZERO
