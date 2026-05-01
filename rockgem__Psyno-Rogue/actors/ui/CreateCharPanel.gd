extends Panel

@onready var characters_list = get_node('%CharactersList').get_children()
@onready var weapons_list = get_node('%WeaponsSelectList')
@onready var info = get_node('%Info')
@onready var c = get_node('%Class')
@onready var n = get_node('%Name')
@onready var weapon_label = get_node('%WeaponLabel')


var current_char_selected = null
var current_weapon_selected = null


func _ready():
	for child in characters_list:
		child.clicked.connect(on_character_clicked)
	
	load_characters()
	load_weapons()
	
	on_character_clicked(characters_list[0])


func load_characters():
#	var f = FileAccess.open("res://reso/data/characters_data.json", FileAccess.READ)
#	var j = JSON.new()
#	j.parse(f.get_as_text())
#	var data = j.data
	
	var data = ManagerGame.player_data['characters']
	
	var count = 0
	for char in data:
		characters_list[count].set('theme_override_styles/panel', load("res://reso/styles/panel_gray.tres"))
		characters_list[count].data = data[char]
		characters_list[count].display(char)
		count += 1


func load_weapons():
	if FileAccess.file_exists("res://addons/item_creator/data/weapons.json") == false:
		return
	
#	var f = FileAccess.open("res://addons/item_creator/data/weapons.json", FileAccess.READ)
#	var j = JSON.new()
#	j.parse(f.get_as_text())
#	var data = j.data
	
	var data = ManagerGame.player_data['weapons']
	
	for weapon in data:
		var wd = load("res://actors/ui/WeaponSelectDisplay.tscn").instantiate()
		wd.clicked.connect(on_weapon_clicked)
		wd.display(data[weapon], weapon)
#		wd.get_node('Icon').texture = load("res://reso/data/icons/%s.tres" % data[weapon]['id'])
		
		weapons_list.add_child(wd)
	
	on_weapon_clicked(weapons_list.get_child(0))


func on_character_clicked(own):
	if own.data['is_unlocked'] == false:
		return
	
	if current_char_selected:
		current_char_selected.selected(false)
	
	current_char_selected = own
	current_char_selected.selected(true)
	
	c.text = current_char_selected.data['class']
	n.text = current_char_selected.data['name']
	
	info.text = current_char_selected.data['info']
	
	ManagerGame.creation_char_selected = current_char_selected.data


func on_weapon_clicked(own):
	if current_weapon_selected:
		current_weapon_selected.selected(false)
	
	current_weapon_selected = own
	current_weapon_selected.selected(true)
	
	weapon_label.text = own.n
	
	ManagerGame.creation_weapon_selected = own.data


func _on_cancel_pressed():
	hide()


func _on_create_pressed():
	Loading.load_scene("res://scenes/World.tscn")
