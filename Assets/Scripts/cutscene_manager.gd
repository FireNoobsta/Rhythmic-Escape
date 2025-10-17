extends Node2D

@onready var player := %Player
@onready var audio_manager := %AudioManager
@onready var mainDoor := $"../MainDoor"
@onready var backDoor := $"../BackDoor"
var laserScene := preload("res://Assets/Scenes/Traps/DeathLaser.tscn")
var pauseScene := preload("res://Assets/Scenes/PauseMenu.tscn")
var gameOverScene := preload("res://Assets/Scenes/GameOverScreen.tscn")
var spawnedMenu : Control = null
var cutsceneTriggered = false

func _ready():
	process_mode = Node.PROCESS_MODE_ALWAYS
	player.just_died.connect(GameOver)

func PauseGame():
	get_tree().paused = true
	spawnedMenu = pauseScene.instantiate()
	spawnedMenu.get_node("CanvasLayer/Panel/ResumeButton").pressed.connect(UnpauseGame)
	add_child(spawnedMenu)

func UnpauseGame():
	get_tree().paused = false
	if spawnedMenu != null:
		spawnedMenu.queue_free()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Pause"):
		if get_tree().paused:
			UnpauseGame()
		else:
			PauseGame()

func GameOver():
	get_tree().paused = true
	var spawnedNode = gameOverScene.instantiate()
	add_child(spawnedNode)

func StartUpLaser(_body):
	if cutsceneTriggered:
		return
	cutsceneTriggered = true
	
	audio_manager.musicPlayer.stream_paused = true
	backDoor.enabled = true
	await get_tree().create_timer(2.0).timeout
	
	player.MaskLight()
	await get_tree().create_timer(1.0).timeout
	
	var spawnedLaser = laserScene.instantiate()
	spawnedLaser.transform.origin.x = 2700.0
	get_parent().add_child(spawnedLaser)
	await get_tree().create_timer(1.0).timeout
	
	mainDoor.enabled = false
	audio_manager.musicPlayer.stream_paused = false
