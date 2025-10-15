class_name Player
extends CharacterBody2D


const SPEED = 300.0
var health : int = 3
var earlyJud := preload("res://Assets/Scenes/early_judgement.tscn")
var lateJud := preload("res://Assets/Scenes/late_judgement.tscn")
var perfectJud := preload("res://Assets/Scenes/perfect_judgement.tscn")

#const JUMP_VELOCITY = -400.0

func ShowJudgement(jud : PackedScene):
	var spawnedNode = jud.instantiate()
	add_child(spawnedNode)

func ShowEarlyJudgement():
	ShowJudgement(earlyJud)

func ShowLateJudgement():
	ShowJudgement(lateJud)

func ShowPerfectJudegment():
	ShowJudgement(perfectJud)

func TakeDamage():
	health -= 1
	print("Ouch!")

func _physics_process(delta: float) -> void:
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var direction := Input.get_axis("ui_left", "ui_right")
	#if direction:
	#	velocity.x = direction * SPEED
	#else:
	#	velocity.x = move_toward(velocity.x, 0, SPEED)
	
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") * SPEED
	move_and_slide()
