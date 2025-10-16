class_name Trap
extends Node2D

var currBeat = 0
var parryBeat = -1
var margin = 0.050
var isActive = false
@onready var audio_manager = %AudioManager
@onready var player : Player = %Player
var beat_methods : Array[Callable] = []
var isParried = false
var attemptedParry = false

func OnBeat():
	#print("beep " + str(currBeat))
	if not isActive:
		return
	
	if currBeat < beat_methods.size():
		beat_methods[currBeat].call()
	currBeat += 1
	
	if currBeat == parryBeat:
		CheckIfMissedParry()

func OnSuccess():
	#print("Successful parry! Error: " + str(audio_manager.beatError * 1000) + "ms")
	attemptedParry = true
	isParried = true
	player.ShowPerfectJudegment()

func OnFailure(isEarly : bool):
	#print("Failed parry! Error: " + str(audio_manager.beatError * 1000) + "ms")
	attemptedParry = true
	if isEarly:
		print("TOO EARLY! Error: " + str(audio_manager.beatError * 1000) + "ms")
		player.ShowEarlyJudgement()
	else:
		print("TOO LATE! Error: " + str(audio_manager.beatError * 1000) + "ms")
		player.ShowLateJudgement()

func CheckIfMissedParry():
	audio_manager.just_missed_beat.connect(AfterParryWindow)
	#await get_tree().create_timer(margin).timeout
	#AfterParryWindow()

func AfterParryWindow():
	if audio_manager.just_missed_beat.is_connected(AfterParryWindow):
		audio_manager.just_missed_beat.disconnect(AfterParryWindow)
	if not isParried:
		#print("TRAPPED")
		pass
	else:
		#print("PARRIED")
		pass
	#print("This is after the parry window, so the error should be 0.05. Error: " + str(audio_manager.beatError))

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Parry"):
		#print("wawa")
		if attemptedParry:
			return
		var isBeforeBeat = currBeat == parryBeat - 1
		var isAfterBeat = currBeat == parryBeat
		var error = audio_manager.beatError
		var isSuccess = false
		var isFailure = false
		var isEarly = false
		if isBeforeBeat:
			isSuccess = (error <= 0) and (absf(error) < margin)
			if not isSuccess:
				isFailure = (error <= 0) and (absf(error) < 3 * margin)
				isEarly = true
		elif isAfterBeat:
			isSuccess = (error >= 0) and (absf(error) < margin)
			if not isSuccess:
				isFailure = (error >= 0) and (absf(error) < 3 * margin)
				isEarly = false
		
		if isSuccess:
			OnSuccess()
		elif isFailure:
			OnFailure(isEarly)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	audio_manager.beat_occurred.connect(OnBeat)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
