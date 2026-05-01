extends Panel



export(String, 'helm', 'armor', 'weapon_1', 'weapon_2') var type_allowed


var item: Item



func _ready():
	pass


func display_item(item):
	self.item = item
	ManagerGame.player_data['equips'][type_allowed] = item.props
	
	$Icon.texture = load("res://assets/items/%s.png" % item.props['id'])


func is_item_allowed(item: Item) -> bool:
	if item == null:
		return false
	
	if item.props['type'] == 'weapon' and type_allowed == 'weapon_1' or type_allowed == 'weapon_2':
		pass
	if item.props['type'] != type_allowed:
		return false
	
	return true


func _on_EquipSlot_gui_input(event):
	if event is InputEventScreenTouch and !event.pressed:
		if ManagerInventory.current_item_draggin:
			if is_item_allowed(ManagerInventory.current_item_draggin):
				display_item(ManagerInventory.current_item_draggin)
				
				ManagerInventory.current_item_draggin = null
				ManagerInventory.current_slot_picked = null
			else:
				ManagerInventory.current_slot_picked.display_back(ManagerInventory.current_item_draggin)
