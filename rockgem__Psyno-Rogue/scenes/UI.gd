extends Control

@onready var xp_bar = $XPBar
@onready var hp = $HUD/HP
@onready var xp = $HUD/XP
@onready var coins = get_node('%Coins')
@onready var time = $Time
@onready var timer = $Timer


func _ready():
	ManagerGame.global_ui_ref = self
	
	ManagerGame.xp_changed.connect(on_xp_changed)
	ManagerGame.hp_changed.connect(on_hp_changed)
	ManagerGame.coins_changed.connect(on_coins_changed)
	ManagerGame.game_over.connect(on_game_over)
	
	$ShopControl.closed.connect(on_shop_closed)


func _physics_process(delta):
	time.text = str(snapped($Timer.time_left, .1))


func set_xp_bar(value, max_value):
	xp.get_node("ProgressBar").value = value
	xp.get_node("ProgressBar").max_value = max_value
	
	hp.get_node("ProgressBar").value = ManagerGame.global_player_ref.get_node('Hurtbox').hp
	hp.get_node("ProgressBar").max_value = ManagerGame.global_player_ref.get_node('Hurtbox').hp
	
	
	xp.get_node("ProgressBar/Label").text = '%s/%s' % [str(xp.get_node("ProgressBar").value), str(xp.get_node("ProgressBar").max_value)]
	hp.get_node("ProgressBar/Label").text = '%s/%s' % [str(hp.get_node("ProgressBar").value), str(hp.get_node("ProgressBar").max_value)]
	
	$Wave.text = 'Wave %s' % ManagerGame.global_world_ref.wave
	coins.text = str(ManagerGame.global_world_ref.coins)


func on_xp_changed():
	xp.get_node("ProgressBar").value = ManagerGame.global_world_ref.xp
	xp.get_node("ProgressBar").max_value = ManagerGame.global_world_ref.xp_max
	
	xp.get_node("ProgressBar/Label").text = '%s/%s' % [str(xp.get_node("ProgressBar").value), str(xp.get_node("ProgressBar").max_value)]


func on_hp_changed():
	hp.get_node("ProgressBar").value = ManagerGame.global_player_ref.get_node('Hurtbox').hp
	
	hp.get_node("ProgressBar/Label").text = '%s/%s' % [str(hp.get_node("ProgressBar").value), str(hp.get_node("ProgressBar").max_value)]


func on_coins_changed():
	coins.text = str(ManagerGame.global_world_ref.coins)
	
	Sfx.get_node("Coin").play()


func on_game_over():
	timer.stop()
	var panel = $CanvasLayer/GameOverControl/Panel
	panel.pivot_offset.x = panel.size.x / 2
	panel.scale.x = 0.0
	
	$CanvasLayer/GameOverControl/Panel/VBoxContainer/Label2.text = 'Waves: %s' % ManagerGame.global_world_ref.wave
	$CanvasLayer/GameOverControl/Panel/VBoxContainer/Label3.text = 'Earned Gold: %s' % ManagerGame.global_world_ref.coins
	$CanvasLayer/GameOverControl.show()
	
	ManagerGame.player_data['gold'] += ManagerGame.global_world_ref.coins
	
	var t = create_tween()
	t.tween_property(panel, 'scale:x', 1.0, .3).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	
	get_tree().paused = true


func on_shop_closed():
	timer.start()


func _on_timer_timeout():
	get_tree().paused = true
	
	$ShopControl.roll_items()
	
	ManagerGame.global_world_ref.wave += 1
	
	$Wave.text = 'Wave %s' % ManagerGame.global_world_ref.wave
	
	# increase enemies hp and difficulty every 3 waves completed
	if ManagerGame.global_world_ref.wave % 3 == 0:
		ManagerGame.global_world_ref.enemy_mult += .4


func _on_quit_pressed():
	get_tree().paused = false
	
	Loading.load_scene("res://scenes/Menu.tscn")
