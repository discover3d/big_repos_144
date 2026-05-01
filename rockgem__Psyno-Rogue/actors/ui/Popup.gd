extends Control


var data_ref


func pop(data):
	data_ref = data
	
	$Panel/VBox/ItemName.text = data['name']
	
	var panel = $Panel
	panel.pivot_offset.x = panel.size.x / 2
	panel.scale.x = 0.0
	var t = create_tween()
	t.tween_property(panel, 'scale:x', 1.0, .3).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	
	show()


func _on_close_pressed():
	hide()


func _on_recycle_pressed():
	ManagerGame.global_player_ref.remove_weapon(data_ref['name'])
	
	find_parent('ShopControl').refresh()
	
	hide()
