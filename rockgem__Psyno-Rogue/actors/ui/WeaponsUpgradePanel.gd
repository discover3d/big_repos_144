extends Panel

@onready var list = $CenterContainer/GridContainer
@onready var stats_box = $Panel/StatsBox


var current_selected = null

func _ready():
	load_weapons()


func load_weapons():
	var keys = ManagerGame.player_data['weapons'].keys()
	for stat in ManagerGame.player_data['weapons'][keys[0]]:
		var stat_box = load("res://actors/ui/WeaponStatBox.tscn").instantiate()
		stat_box.get_node('Label').text = stat.replace('_', ' ').to_pascal_case() + ':'
		
		stats_box.add_child(stat_box)
	
	for weapon in ManagerGame.player_data['weapons']:
		var wd = load("res://actors/ui/WeaponSelectDisplay.tscn").instantiate()
		wd.display(ManagerGame.player_data['weapons'][weapon], weapon)
		wd.clicked.connect(on_clicked)
		
		list.add_child(wd)
	
	on_clicked(list.get_child(0))


func on_clicked(own):
	if current_selected:
		current_selected.selected(false)
	
	current_selected = own
	current_selected.selected()
