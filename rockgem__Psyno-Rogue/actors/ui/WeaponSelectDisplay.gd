extends Panel


signal clicked(own)

var data
var n


func display(data, n):
	self.data = data
	self.n = n
	
	$Icon.texture = load("res://reso/data/icons/%s.tres" % data['id'])


func selected(b: bool = true):
	if b:
		set('theme_override_styles/panel', load("res://reso/styles/panel_green.tres"))
	else:
		set('theme_override_styles/panel', load("res://reso/styles/panel_gray.tres"))


func _on_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		clicked.emit(self)
