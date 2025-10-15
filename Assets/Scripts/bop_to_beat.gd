extends Node2D
@export var transformOffset := Vector2(0.0, -1.0)
@export var scaleOffset := Vector2(1.0, 1.0)
@onready var audio_manager = get_tree().get_first_node_in_group("audio_manager")
@onready var initTransform = Transform2D(transform)
@onready var BopTransform = initTransform.translated(transformOffset).scaled(scaleOffset)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_manager.beat_occurred.connect(Bop)

func Bop():
	transform = BopTransform
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	var ratio = audio_manager.intervalTime / (audio_manager.beatInterval / 4)
	var interpWeight = clampf(ratio, 0, 1)
	transform = BopTransform.interpolate_with(initTransform, interpWeight)
	
	
