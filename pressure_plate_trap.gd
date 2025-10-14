class_name PressurePlateTrap
extends Trap

const CLICK = preload("res://Assets/Sounds/click3.wav")
const BEEP1 = preload("res://Assets/Sounds/alert.wav")
const BEEP2 = preload("res://Assets/Sounds/important1.wav")

@onready var audioPlayer := $AudioStreamPlayer2D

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
	audioPlayer.stream = BEEP1
	audioPlayer.play()

func StartUpBeep():
	print("Ding!")
	audioPlayer.stream = BEEP2
	audioPlayer.play()

func DeployCrusher():
	print("BAM!")

func SteppedOnPlate(body):
	#print("click?")
	if not isActive:
		audioPlayer.stream = CLICK
		audioPlayer.play()
		isActive = true
		modulate = modulate.darkened(0.4)

func _on_body_entered(body):
	SteppedOnPlate(body)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
