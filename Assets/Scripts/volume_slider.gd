extends HSlider

@export var audioBus : String = "Master"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(audioBus), linear_to_db(0.5))


func _value_changed(new_value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index(audioBus), linear_to_db(new_value / 100.0))
