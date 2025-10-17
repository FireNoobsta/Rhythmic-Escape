extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(OnEnter)
	

func OnEnter(body):
	if body is Player:
		get_tree().change_scene_to_file("res://Assets/Scenes/VictoryScreen.tscn")
