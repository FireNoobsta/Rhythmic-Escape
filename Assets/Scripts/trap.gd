class_name Trap
extends Node2D

var currBeat = 0
var parryBeat = -1
var margin = 0.050
var isActive = false
@onready var audio_manager = %AudioManager
var beat_methods : Array[Callable] = []


func OnBeat():
	#print("beep " + str(currBeat))
	if not isActive:
		return
	
	if currBeat < beat_methods.size():
		beat_methods[currBeat].call()
	currBeat += 1

func OnSuccess():
	print("Successful parry! Error: " + str(audio_manager.beatError * 1000) + "ms")
	pass

func OnFailure():
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Parry"):
		#print("wawa")
		var isBeforeBeat = currBeat == parryBeat - 1
		var isAfterBeat = currBeat == parryBeat
		var error = audio_manager.beatError
		var isSuccess = false
		if isBeforeBeat:
			isSuccess = (error <= 0) and (absf(error) < margin)
		elif isAfterBeat:
			isSuccess = (error >= 0) and (absf(error) < margin)
		
		if isBeforeBeat:
			print("Error was " + str(error*1000) + "ms BEFORE")
		elif isAfterBeat:
			print("Error was " + str(error*1000) + "ms AFTER")
		
		if isSuccess:
			OnSuccess()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_manager.beat_occurred.connect(OnBeat)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
