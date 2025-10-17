class_name Player
extends CharacterBody2D


const SPEED = 300.0
var health : int = 3
@onready var hLabel := $CanvasLayer/HealthLabel
var earlyJud := preload("res://Assets/Scenes/early_judgement.tscn")
var lateJud := preload("res://Assets/Scenes/late_judgement.tscn")
var perfectJud := preload("res://Assets/Scenes/perfect_judgement.tscn")
var lightMasker := preload("res://Assets/Scenes/LightMasker.tscn")

signal just_died
#const JUMP_VELOCITY = -400.0

func MaskLight():
	var spawnedNode = lightMasker.instantiate()
	add_child(spawnedNode)

func ShowJudgement(jud : PackedScene):
	var spawnedNode = jud.instantiate()
	add_child(spawnedNode)

func ShowEarlyJudgement():
	ShowJudgement(earlyJud)

func ShowLateJudgement():
	ShowJudgement(lateJud)

func ShowPerfectJudegment():
	ShowJudgement(perfectJud)

func UpdateHealthDisplay():
	hLabel.text = "Health: " + str(health)

func TakeDamage(amt : int):
	health -= amt
	UpdateHealthDisplay()
	if health <= 0:
		PlayerDeath()
	#print("Ouch!")

func PlayerDeath():
	print("Player Died")
	just_died.emit()

func _process(delta: float) -> void:
	
	velocity = Input.get_vector("Left", "Right", "Up", "Down") * SPEED
	move_and_slide()
