extends Node2D
@onready var musicPlayer = $MusicPlayer
@export var BPM = 120.0
@export var initOffset = 0.0

var lastIntervalTime = 0
var audioPosition = 0
var beatDistance = BPM
var beatInterval = 60.0 / BPM
var intervalTime = fmod(audioPosition, beatInterval)
var beatError = 0.0 #Error at this frame in seconds
var margin = 0.050
var emmitedMissWindow = false

signal beat_occurred
signal just_missed_beat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("audio_manager")
	musicPlayer.stream_paused

func GetIntervalTime():
	return intervalTime

func GetBeatError():
	return beatError

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	audioPosition = musicPlayer.get_playback_position() + initOffset
	beatDistance = musicPlayer.pitch_scale
	beatInterval = 60.0/BPM
	intervalTime = fmod(audioPosition, beatInterval)
	if (lastIntervalTime > intervalTime):
		beat_occurred.emit()
		emmitedMissWindow = false
	lastIntervalTime = intervalTime
	
	if intervalTime < (beatInterval / 2):
		beatError = intervalTime
	else:
		beatError = intervalTime - beatInterval
	beatError = beatError / musicPlayer.pitch_scale #normalize to actual seconds
	if (not emmitedMissWindow) and intervalTime >= margin:
		just_missed_beat.emit()
		emmitedMissWindow = true
