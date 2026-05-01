extends Panel


signal clicked


func _on_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		Sfx.get_node("Click").play()
		
		clicked.emit()
