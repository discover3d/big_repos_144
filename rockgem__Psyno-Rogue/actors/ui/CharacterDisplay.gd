extends Panel


signal clicked(own)


var char = ''
var data

func display(char_name):
	char = char_name
#	$TextureRect.texture = load("res://reso/data/sprites/%s.tres" % char_name)
	$Sprite2D.texture = load("res://reso/data/sprites/%s.tres" % char_name)
	
	if data['is_unlocked']:
		$Lock.hide()
		$Sprite2D.modulate = Color.WHITE
	else:
		$Lock.show()
		set('theme_override_styles/panel', load("res://reso/styles/panel_locked.tres"))
		$Sprite2D.modulate = Color.BLACK


func selected(b: bool = true):
	if b:
		set('theme_override_styles/panel', load("res://reso/styles/panel_green.tres"))
	else:
		set('theme_override_styles/panel', load("res://reso/styles/panel_gray.tres"))


func _on_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		Sfx.get_node("Pop").play()
		
		clicked.emit(self)
