class_name PressurePlateTrap
extends Trap

const CLICK = preload("res://Assets/Sounds/click3.wav")
const BEEP1 = preload("res://Assets/Sounds/alert.wav")
const BEEP2 = preload("res://Assets/Sounds/important1.wav")

@onready var audioPlayer := $AudioStreamPlayer2D
@onready var trapBox := $TrapHitBox
@onready var plateSprite := $Sprite2D
var playerHit = false
#var player : Player = null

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
	#print("Trap Active!")
	audioPlayer.stream = BEEP1
	audioPlayer.play()

func StartUpBeep():
	#print("Ding!")
	audioPlayer.stream = BEEP2
	audioPlayer.play()

func DeployCrusher():
	#print("BAM!")
	trapBox.visible = true
	trapBox.monitoring = true

func EnteredTrap(body):
	playerHit = true

func AfterParryWindow():
	super()
	if (playerHit and !isParried):
		#print("HIT BY TRAP!")
		player.TakeDamage(1)
	elif (playerHit and isParried):
		#print("PARRIED THE TRAP")
		pass
	else:
		#print("AVOIDED TRAP")
		pass

func SteppedOnPlate(body: Player):
	if not isActive:
		audioPlayer.stream = CLICK
		audioPlayer.play()
		isActive = true
		plateSprite.modulate = plateSprite.modulate.darkened(0.4)
		#modulate = modulate.darkened(0.4)

func _on_body_entered(body):
	if body is Player:
		#player = body
		SteppedOnPlate(body)


func _on_trap_hit_box_body_entered(body) -> void:
	if body is Player:
		#print("Player hit trap!")
		EnteredTrap(body)
