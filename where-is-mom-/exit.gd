extends Area2D

@export_file("*.tscn") var next_scene := ""  

func _ready() -> void:
	hide()                  
	monitoring = false      
	body_entered.connect(_on_body_entered)


func open() -> void:
	show()
	set_deferred("monitoring", true)

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("Level complete!")
		get_tree().call_deferred("change_scene_to_file", next_scene)
