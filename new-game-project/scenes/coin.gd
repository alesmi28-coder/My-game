extends Area2D

var can_collect := false

func _ready():
	await get_tree().process_frame
	can_collect = true

func _on_body_entered(_body):
	if not can_collect:
		return

	queue_free()
