extends Node


signal xp_changed
signal hp_changed
signal coins_changed
signal gold_changed
signal game_over
signal wave_changed


var global_world_ref = null
var global_player_ref = null
var global_ui_ref = null

var SAVE_PATH = 'user://player_data.json'
var player_data = {
	'gold': 100,
	'characters': {},
	'weapons': {},
	'settings': {
		'music': true,
		'sfx': true,
	}
}


var weapons_data = {}


var creation_char_selected
var creation_weapon_selected


func _ready():
	var f = FileAccess.open("res://addons/item_creator/data/weapons.json", FileAccess.READ)
	var j = JSON.new()
	j.parse(f.get_as_text())
	
	weapons_data = j.data
	
	f.close()
	
	if FileAccess.file_exists(SAVE_PATH):
		load_game()
	else:
		new_game()


func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_WM_GO_BACK_REQUEST or what == NOTIFICATION_APPLICATION_PAUSED:
		save_game()


func save_game():
	var f = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if f:
		print_debug('save game ok')
		f.store_string(JSON.stringify(player_data, '', false))
	else:
		print_debug('save game error')
	
	f.close()
	


func load_game():
	var f = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var j = JSON.new()
	j.parse(f.get_as_text())
	
	player_data = j.data
	
	f.close()


func new_game():
	print_debug('new game created')
	var f = FileAccess.open("res://reso/data/characters_data.json", FileAccess.READ)
	var j = JSON.new()
	j.parse(f.get_as_text())
	
	var characters_data = j.data
	
	player_data['weapons'] = weapons_data
	player_data['characters'] = characters_data
	
	save_game()
