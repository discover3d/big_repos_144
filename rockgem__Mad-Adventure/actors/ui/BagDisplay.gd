extends Panel


var item: Item = null


func display_item(data: Dictionary):
	if data.empty():
		return
	
	item = Item.new()
	item.props = data.duplicate()
	
	if item.props['stack'] > 1:
		$Amount.text = 'x' + str(item.props['stack'])
		$Amount.show()
	
	$Icon.texture = load("res://assets/items/%s.png" % item.props['id'])


func display_back(item: Item):
	self.item = item
	
	if item.props['stack'] > 1:
		$Amount.text = 'x' + str(item.props['stack'])
		$Amount.show()
	
	$Icon.texture = load("res://assets/items/%s.png" % item.props['id'])


func remove_item():
	$Icon.texture = null
	item = null
	$Amount.hide()


func pick_item():
	item = null
	$Amount.hide()
	$Icon.texture = null


func _on_BagDisplay_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		if ManagerInventory.current_item_draggin and item == null:
			item = ManagerInventory.current_item_draggin
			display_item(item.props)
			
			ManagerInventory.current_item_draggin = null
			ManagerInventory.current_slot_picked = null
			return
	
	if event is InputEventScreenTouch and !event.pressed:
		if item and ManagerInventory.current_item_draggin == null:
			ManagerInventory.current_item_draggin = item
			ManagerInventory.current_slot_picked = self

			pick_item()

#
#func _on_BagDisplay_visibility_changed():
#	if visible == false:
#		if ManagerInventory.current_slot_picked:
#			ManagerInventory.current_slot_picked.display_item(ManagerInventory.current_item_draggin.props)
