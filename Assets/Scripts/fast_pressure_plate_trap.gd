class_name FastPressurePlateTrap
extends PressurePlateTrap


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	beat_methods.pop_front()
	parryBeat = 2
