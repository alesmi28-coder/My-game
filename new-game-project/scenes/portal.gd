extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print("Something entered")
	
	if body.is_in_group("player_edited_code"):
		print("Player detected")
		body.global_position = $Marker2Ddestination.global_position
