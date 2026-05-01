extends StaticBody3D

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Emojis"):
		queue_free()
		get_tree().change_scene_to_file("res://scenes/game_over.tscn")
