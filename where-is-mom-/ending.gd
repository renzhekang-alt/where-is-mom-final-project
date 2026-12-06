extends Control

func _ready() -> void:
	$PlayAgain.pressed.connect(_on_play_again)   


func _on_play_again() -> void:
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
