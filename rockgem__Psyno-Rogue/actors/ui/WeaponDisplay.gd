extends Panel

signal clicked

var data


#func _make_custom_tooltip(for_text):
#	var popup = load("res://actors/ui/ItemPopup.tscn").instantiate()
#
#	return popup


func display(data):
	self.data = data
	
	$Icon.texture = load("res://reso/data/icons/%s.tres" % data['id'])


func _on_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		Sfx.get_node("Pop").play()
		
		clicked.emit(self)
