extends Area2D

@export var velocity : Vector2 = Vector2(100.0, 0.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	transform = transform.translated(velocity * delta)


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.TakeDamage(3)
