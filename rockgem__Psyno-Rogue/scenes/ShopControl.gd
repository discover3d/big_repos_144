extends Control

signal closed


@onready var coins = get_node('%Coins')
@onready var cards = $CardBox.get_children()
@onready var reroll = $Reroll
@onready var items_list = get_node('%ItemsList')
@onready var weapons_list = get_node('%WeaponsList')
@onready var weapons_amount_label = get_node('%WeaponsAmountLabel')
@onready var pop_up = $CanvasLayer/Popup

#var weapons = {}
var items = {}
var weapons_equip = {}


var reroll_price = 0

func _ready():
	for card in cards:
		card.bought.connect(on_bought)


func roll_items():
	randomize()
	
	coins.text = str(ManagerGame.global_world_ref.coins)
	var arr = ManagerGame.weapons_data.keys()
	arr.shuffle()
	
	var count = 0
	for card in cards:
		card.display(arr[count])
		
		count += 1
	
	refresh()
	
	show()


func refresh():
	coins.text = str(ManagerGame.global_world_ref.coins)
	
	reroll.text = 'Reroll -' + str(reroll_price)
	
	if ManagerGame.global_world_ref.coins < reroll_price:
		reroll.disabled = true
	else:
		reroll.disabled = false
	
	for child in weapons_list.get_children():
		child.queue_free()
	
	for weapon in ManagerGame.global_player_ref.weapons:
		var weapon_display = load("res://actors/ui/WeaponDisplay.tscn").instantiate()
		weapon_display.display(weapon.data)
		weapon_display.clicked.connect(on_item_clicked)
		
		weapons_list.add_child(weapon_display)
	
	weapons_amount_label.text = 'Weapons: %s/%s' % [ManagerGame.global_player_ref.weapons.size(),6]


func on_bought(data):
	ManagerGame.global_player_ref.add_weapon(data)
	
	for child in weapons_list.get_children():
		child.queue_free()
	
	for weapon in ManagerGame.global_player_ref.weapons:
		var weapon_display = load("res://actors/ui/WeaponDisplay.tscn").instantiate()
		weapon_display.display(weapon.data)
		weapon_display.clicked.connect(on_item_clicked)
		
		weapons_list.add_child(weapon_display)


func on_item_clicked(own):
	pop_up.pop(own.data)


func _on_play_pressed():
	hide()
	reroll_price = 0
	
	get_tree().paused = false
	
	closed.emit()


func _on_reroll_pressed():
	ManagerGame.global_world_ref.coins -= reroll_price
	coins.text = str(ManagerGame.global_world_ref.coins)
	
	reroll_price += 8
	
	roll_items()
	refresh()
