extends Control

@onready var coins = get_node('%Coins')

var backgrounds = [
	"res://assets/ui/dungeon background 4.png",
	"res://assets/ui/dungeon background 5.png",
	"res://assets/ui/dungeon background 6.png",
	"res://assets/ui/dungeon background 7.png",
	"res://assets/ui/dungeon background 8.png",
	"res://assets/ui/dungeon background 12.png",
]


func _ready():
	ManagerGame.gold_changed.connect(on_gold_changed)
	
	randomize()
	backgrounds.shuffle()
	$Back.texture = load(backgrounds[0])
	
	coins.text = str(ManagerGame.player_data['gold'])
	
	


func pop_create_panel():
	$CreateCharPanel.show()


func on_gold_changed():
	coins.text = str(ManagerGame.player_data['gold'])


func _on_play_pressed():
	Sfx.get_node("Pop").play()
	
	pop_create_panel()


func _on_category_button_clicked():
	$CharactersUpgradePanel.show()


func _on_category_button_2_clicked():
	$ShopPanel.show()


func _on_close_options_pressed():
	$OptionsPanel.hide()


func _on_options_pressed():
	$OptionsPanel.show()



