extends Panel


@onready var displays = $HBoxContainer.get_children()
@onready var n = $Info/VBoxContainer/Name
@onready var c = $Info/VBoxContainer/Class
@onready var info = $Info
@onready var hp_box = $Info/HP
@onready var damage_box = $Info/Damage
@onready var coins = $Coins
@onready var unlock = $Info/VBoxContainer/Unlock


var upgrade_price_multiplier = 15.0

var current_data_selected

func _ready():
	ManagerGame.gold_changed.connect(on_gold_changed)
	
	hp_box.get_node("Buy").pressed.connect(on_hp_buy_pressed)
	damage_box.get_node("Buy").pressed.connect(on_damage_buy_pressed)


func clear():
	for child in $HBoxContainer.get_children():
		child.queue_free()


func load_characters():
	coins.text = '%s'  % ManagerGame.player_data['gold']
	
	clear()
	
	var data = ManagerGame.player_data['characters']
	
	for c in data:
		var display = load("res://actors/ui/CharacterDisplay.tscn").instantiate()
		display.data = data[c]
		display.display(c)
		display.clicked.connect(on_clicked)
		
		$HBoxContainer.add_child(display)


func on_clicked(own):
	current_data_selected = own.data
	
	if own.data['is_unlocked'] == false:
		n.text = 'Locked'
		c.text = 'Locked'
		hp_box.get_node("Buy").disabled = true
		damage_box.get_node("Buy").disabled = true
		
		unlock.text = 'Unlock %s' % current_data_selected['price']
		unlock.show()
	else:
		n.text = own.data['name']
		c.text = own.data['class']
		hp_box.get_node("Buy").disabled = false
		damage_box.get_node("Buy").disabled = false
		
		unlock.hide()
	
	info.show()
	
	var hp_price = own.data['hp'] * upgrade_price_multiplier
	var damage_price = own.data['damage'] * upgrade_price_multiplier
	
	if hp_price > ManagerGame.player_data['gold']:
		hp_box.get_node("Buy").disabled = true
	if damage_price > ManagerGame.player_data['gold']:
		damage_box.get_node("Buy").disabled = true
	
	hp_box.get_node("Amount").text = '%s' % own.data['hp']
	hp_box.get_node("Buy").text = '%s' % str(hp_price)
	
	damage_box.get_node("Amount").text = '%s' % own.data['damage']
	damage_box.get_node("Buy").text = '%s' % str(damage_price)


func on_hp_buy_pressed():
	Sfx.get_node('Spell').play()
	
	var price = current_data_selected['hp'] * upgrade_price_multiplier
	
	ManagerGame.player_data['gold'] -= price
	ManagerGame.gold_changed.emit()
	current_data_selected['hp'] += 1
	
	hp_box.get_node("Buy").text = '%s' % str(current_data_selected['hp'] * upgrade_price_multiplier)
	hp_box.get_node("Amount").text = '%s' % current_data_selected['hp']
	
	if price * upgrade_price_multiplier > ManagerGame.player_data['gold']:
		hp_box.get_node("Buy").disabled = true


func on_damage_buy_pressed():
	Sfx.get_node('Spell').play()
	
	var price = current_data_selected['damage'] * upgrade_price_multiplier
	
	ManagerGame.player_data['gold'] -= price
	ManagerGame.gold_changed.emit()
	current_data_selected['damage'] += 1
	
	damage_box.get_node("Buy").text = '%s' % str(current_data_selected['damage'] * upgrade_price_multiplier)
	damage_box.get_node("Amount").text = '%s' % current_data_selected['damage']
	
	if price * upgrade_price_multiplier > ManagerGame.player_data['gold']:
		damage_box.get_node("Buy").disabled = true


func _on_visibility_changed():
	if visible:
		load_characters()


func on_gold_changed():
	coins.text = '%s'  % ManagerGame.player_data['gold']
	
	Sfx.get_node('Coin').play()


func _on_back_pressed():
	hide()


func _on_unlock_pressed():
	if ManagerGame.player_data['gold'] >= current_data_selected['price']:
		current_data_selected['is_unlocked'] = true
		
		info.hide()
		unlock.hide()
		load_characters()
		
		ManagerGame.player_data['gold'] -= current_data_selected['price']
		ManagerGame.gold_changed.emit()
