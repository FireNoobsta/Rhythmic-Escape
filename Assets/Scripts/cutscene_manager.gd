extends Node2D

@onready var player := %Player
@onready var audio_manager := %AudioManager
@onready var mainDoor := $"../MainDoor"
@onready var backDoor := $"../BackDoor"
var laserScene := preload("res://Assets/Scenes/Traps/DeathLaser.tscn")
var cutsceneTriggered = false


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
