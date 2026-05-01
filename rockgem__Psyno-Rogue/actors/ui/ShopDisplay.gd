extends Panel

signal clicked

@export var icon: Texture2D
@export var price = 0.99
@export var amount = 500
@export var item_id = 'coin'

func _ready():
	$Amount.text = '%s Coins' % amount
	$Price.text = '$%s' % price
	$TextureRect.texture = icon


func _on_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		clicked.emit(self)
		
		Sfx.get_node("Click").play()
