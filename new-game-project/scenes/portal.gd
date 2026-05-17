extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player_edited_code"):
		body.set_position($Marker2Ddestination.global_position)
