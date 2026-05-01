extends Tabs

onready var list = get_node('%InvList')



func _ready():
	pass


func refresh_list():
	for child in list.get_children():
		child.remove_item()
	
	var count = 0
	for dict in ManagerGame.player_data['inv_items']:
		if dict != {}:
			list.get_child(count).display_item(dict)
		
		count += 1


func _on_Bag_visibility_changed():
	if ManagerInventory.current_slot_picked:
		ManagerInventory.current_slot_picked.display_item(ManagerInventory.current_item_draggin.props)
		ManagerInventory.current_slot_picked = null
		ManagerInventory.current_item_draggin = null
	
	var count = 0
	for slot in list.get_children():
		if slot.item != null:
			ManagerGame.player_data['inv_items'][count] = slot.item.props
		else:
			ManagerGame.player_data['inv_items'][count] = {}
		
		count += 1
	
	ManagerGame.collection.update(Firebase.Auth.auth['localid'], ManagerGame.player_data)
