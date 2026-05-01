extends Panel


@onready var music_box = $VBoxContainer/MusicBox
@onready var sfx_box = $VBoxContainer/SFXBox


func _ready():
	music_box.get_node("CheckBox").button_pressed = ManagerGame.player_data['settings']['music']
	sfx_box.get_node("CheckBox").button_pressed = ManagerGame.player_data['settings']['sfx']
	
	AudioServer.set_bus_mute(1, !ManagerGame.player_data['settings']['music'])
	AudioServer.set_bus_mute(2, !ManagerGame.player_data['settings']['sfx'])


func _on_check_box_pressed(s):
	ManagerGame.player_data['settings'][s] = !ManagerGame.player_data['settings'][s]
	
	match s:
		'music': AudioServer.set_bus_mute(1, !ManagerGame.player_data['settings'][s])
		'sfx': AudioServer.set_bus_mute(2, !ManagerGame.player_data['settings'][s])
