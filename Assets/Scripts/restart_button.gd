extends Button

func RestartGame():
	if get_tree().paused:
		get_tree().paused = false
	get_tree().change_scene_to_file("res://Assets/Scenes/game.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.pressed.connect(RestartGame)
