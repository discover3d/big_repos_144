extends Button

func _ready() -> void:
	grab_focus()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
func _on_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/root_node.tscn")
