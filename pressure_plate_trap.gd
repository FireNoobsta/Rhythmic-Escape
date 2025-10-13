class_name PressurePlateTrap
extends Trap


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super()
	parryBeat = 3
	#isActive = true
	#body_entered.connect(SteppedOnPlate)
	beat_methods.append(InitActivation)
	beat_methods.append(StartUpBeep)
	beat_methods.append(DeployCrusher)

func InitActivation():
	print("Trap Active!")

func StartUpBeep():
	print("Ding!")

func DeployCrusher():
	print("BAM!")

func SteppedOnPlate(body):
	print("click?")
	isActive = true

func _on_body_entered(body):
	SteppedOnPlate(body)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
