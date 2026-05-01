@tool
extends Control



@onready var stats_box = get_node('%StatsBox')
@onready var list = get_node('%List')

var is_editing = false


func _ready():
	load_weapons()


func get_data(path: String) -> Dictionary:
	var data
	
	var f = FileAccess.open(path, FileAccess.READ)
	var j = JSON.new()
	j.parse(f.get_as_text())
	
	data = j.data
	
	f.close()
	
	return data


func load_weapons():
	list.clear()
	
	var dict = get_data("res://addons/item_creator/data/weapons.json")
	
	for w in dict:
		list.add_item(w)


func save_item():
	if get_node('%Name').get_node('LineEdit').text == '':
		return
	
	var dict = {}
	
	if FileAccess.file_exists("res://addons/item_creator/data/weapons.json") == false:
		var f = FileAccess.open("res://addons/item_creator/data/weapons.json", FileAccess.WRITE)
		f.store_string(JSON.stringify(dict, '', false))
		
		f.close()
	else:
		dict = get_data("res://addons/item_creator/data/weapons.json")
	
	var item_name = get_node('%Name').get_node('LineEdit').text
	var id = get_node('%ID').get_node('LineEdit').text
#	var item_type = get_node('%ItemType').get_node('LineEdit').text
#	var item_rarity = get_node('%ItemRarity').get_node('LineEdit').text
	
	dict[item_name] = {}
	dict[item_name]['id'] = id
	dict[item_name]['name'] = item_name
	dict[item_name]['item_type'] = id
#	dict[item_name]['item_type'] = item_type
#	dict[item_name]['item_rarity'] = item_rarity
	
	for stat in stats_box.get_children():
		dict[item_name][stat.get_node('Label').text.to_lower().replace(' ', '_')] = stat.get_node('Value').value
	
	var f = FileAccess.open("res://addons/item_creator/data/weapons.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(dict, '', false))
	f.close()
	
	load_weapons()


func display_weapon(data):
#	get_node('%Name').get_node('LineEdit').text = data['name']
	get_node('%ID').get_node('LineEdit').text = data['id']
	
	for stat in stats_box.get_children():
		stat.get_node('Value').value = data[stat.get_node('Label').text.to_lower().replace(' ', '_')]
#		data[stat.get_node('Label').text.to_lower().replace(' ', '_')] = stat.get_node('Value').value


func _on_add_pressed():
	save_item()


func _on_list_item_clicked(index, at_position, mouse_button_index):
	is_editing = true
	
	var item_name = list.get_item_text(index)
	
	get_node('%Name').get_node('LineEdit').text = item_name
	
	var dict = get_data("res://addons/item_creator/data/weapons.json")
	
	display_weapon(dict[item_name])
