extends TileMapLayer

#@export var OpenTrigger : Signal
#@export var CloseTrigger : Signal

func DelayedOpenDoor(_body):
	await get_tree().create_timer(1.5).timeout
	enabled = false

func OpenDoor(_body):
	enabled = false

func CloseDoor(_body):
	enabled = true
