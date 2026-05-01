extends Panel

signal bought

@export var delay = 0.1

var data
var price

var is_locked = false


func _ready():
	ManagerGame.coins_changed.connect(on_coins_changed)


func display(weapon_name):
	pivot_offset = size / 2
	scale = Vector2.ZERO
	var t = create_tween()
	t.tween_property(self, 'scale', Vector2.ONE, .3).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT).set_delay(delay)
	
	
	
	modulate = Color.WHITE
	
	$VBoxContainer/Info.text = ''
	
	data = ManagerGame.player_data['weapons'][weapon_name]
	
	$VBoxContainer/Icon.texture = load("res://reso/data/icons/%s.tres" % data['id'])
	$ItemName.text = weapon_name
	$VBoxContainer/Info.text += '\nDamage: %s' % data['damage']
	$VBoxContainer/Info.text += '\nCritical Rate: %s' % data['critical_rate']
	$VBoxContainer/Info.text += '\nCritical Hit: %s' % data['critical_hit']
	$VBoxContainer/Info.text += '\nSpeed: %s' % data['attack_speed']
	
	price = data['damage'] * 4
	$VBoxContainer/Buy.text = str(price)
	
	if ManagerGame.global_world_ref.coins < price:
		$VBoxContainer/Buy.disabled = true
	else:
		$VBoxContainer/Buy.disabled = false
	
	await t.finished
	Sfx.get_node("Pop2").play()


func on_coins_changed():
	if data:
		if ManagerGame.global_world_ref.coins < price:
			$VBoxContainer/Buy.disabled = true
		else:
			$VBoxContainer/Buy.disabled = false


func _on_buy_pressed():
	ManagerGame.global_world_ref.coins -= price
	
	modulate = Color.TRANSPARENT
	bought.emit(data)
