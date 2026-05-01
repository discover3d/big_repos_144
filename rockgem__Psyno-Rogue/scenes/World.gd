extends Node2D


@onready var sort = $Sort

var wave = 1

var xp = 0: set = set_xp
var xp_max = 20
var level = 1
var coins = 0: set = set_coins

var enemies_data = {
	'enemy_1': {
		'hp': 10
	},
	'enemy_2': {
		'hp': 5
	},
	'enemy_3': {
		'hp': 12
	},
	'enemy_4': {
		'hp': 2
	}
}

var enemy_mult = 1.0


func _ready():
	ManagerGame.global_world_ref = self
	
	ManagerGame.global_ui_ref.set_xp_bar(xp, xp_max)
	
	$Sort/Player.set_cam_limits($TL.global_position, $BR.global_position)


func get_closest():
	var enemies = get_tree().get_nodes_in_group('Enemy')
	
	if enemies.is_empty():
		return null
	
	var player_pos = sort.get_node("Player").global_position
	
	var dist = 0.0
	var ref = null
	if is_instance_valid(enemies[0]):
		dist = player_pos.distance_to(enemies[0].global_position)
		ref = enemies[0]
	
	for enemy in enemies:
		if is_instance_valid(enemy) and enemy.is_locked == false:
			var d = player_pos.distance_to(enemy.global_position)
			
			if d < dist:
				dist = d
				ref = enemy
	
	ref.is_locked = true
	
	return ref


func spawn_enemy(enemy_name: String, g_pos: Vector2):
#	var e = load("res://actors/entity/enemies/%s.tscn" % enemy_name).instantiate()
	var e = load("res://actors/entity/enemies/Enemy.tscn").instantiate()
	e.get_node('Sprite2D').texture = load("res://reso/data/sprites/enemies/%s.tres" % enemy_name)
	e.get_node('Hurtbox').hp = ceil(enemies_data[enemy_name]['hp'] * enemy_mult)
	e.global_position = g_pos
	
	sort.add_child(e)


func spawn_spawner_effect(enemy_name: String, g_pos: Vector2):
	var s = load("res://actors/objs/SpawnEffect.tscn").instantiate()
	s.enemy = enemy_name
	s.global_position = g_pos
	
	sort.add_child(s)


func spawn_df(damage, g_pos):
	var df = load("res://actors/objs/DamageFloater.tscn").instantiate()
	df.global_position = g_pos
	df.get_node('Label').text = str(int(damage))
	
	sort.add_child(df)


func spawn_obj(obj, g_pos):
	var i = obj.instantiate()
	i.global_position = g_pos
	
	sort.call_deferred('add_child', i)


func spawn_bullet(b, g_pos, target_pos, damage = 1.0):
	var i = b.instantiate()
	i.global_position = g_pos
	i.dir = g_pos.direction_to(target_pos)
	i.look_at(target_pos)
	i.damage = damage
	
	sort.call_deferred('add_child', i)


func set_xp(new_amount):
	xp = new_amount
	
	ManagerGame.xp_changed.emit()
	
	if xp >= xp_max:
		xp = 0
		
		xp_max *= 1.5


func set_coins(new_amount):
	coins = new_amount
	
	ManagerGame.coins_changed.emit()


func _on_timer_timeout():
	if is_instance_valid(ManagerGame.global_player_ref) == false:
		return
	
	var rand_x = randf_range(ManagerGame.global_player_ref.tl.global_position.x, ManagerGame.global_player_ref.br.global_position.x)
	var rand_y = randf_range(ManagerGame.global_player_ref.tl.global_position.y, ManagerGame.global_player_ref.br.global_position.y)
	
	var orig_pos = Vector2(rand_x, rand_y)
	
	var rand_amount = randi_range(1, 5)
	
	var enemy_type = enemies_data.keys()
	enemy_type.shuffle()
	
	# spawning groups or multiple enemies at once
	for i in rand_amount:
		randomize()
		var x = randf_range(orig_pos.x - 32, orig_pos.x + 32)
		var y = randf_range(orig_pos.y - 32, orig_pos.y + 32)
		var r_pos = Vector2(x, y)
		
		spawn_spawner_effect(enemy_type[0], r_pos)
	
	
