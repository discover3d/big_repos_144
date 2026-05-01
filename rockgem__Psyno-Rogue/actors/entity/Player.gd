extends CharacterBody2D

@onready var tl = $TL
@onready var br = $BR
@onready var joystick_aim = $CanvasLayer/UI/Aim
@onready var sprite = $Sprite2D
@onready var aim = $Aim

var weapon_slots

var vel = Vector2.ZERO
var move_speed = 120.0

var weapons = []


func _ready():
	ManagerGame.global_player_ref = self
	
	weapon_slots = aim.get_children()
	
	if ManagerGame.creation_char_selected != null:
		sprite.texture = load("res://reso/data/sprites/%s.tres" % ManagerGame.creation_char_selected['class'].to_lower())
		$Hurtbox.hp = ManagerGame.creation_char_selected['hp']
	
	if ManagerGame.creation_weapon_selected != null:
		add_weapon(ManagerGame.creation_weapon_selected)
	
	$HPBar.value = $Hurtbox.hp
	$HPBar.max_value = $Hurtbox.hp
	


func _physics_process(delta):
	vel.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	vel.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	if vel != Vector2.ZERO:
		if vel.x < -0.5:
			sprite.flip_h = true
		else:
			sprite.flip_h = false
	
	velocity = vel * move_speed
	
	move_and_slide()


func hit():
	pass


func attack():
	aim.get_child(0).activate()


func add_weapon(data):
	for slot in weapon_slots:
		if slot.get_child_count() <= 0:
			var w = load("res://actors/objs/weapons/Rifle.tscn").instantiate()
			w.data = data.duplicate()
#			w.damage = data['damage']
#			w.attack_speed = data['attack_speed']
			w.get_node('Sprite2D').texture = load("res://reso/data/icons/%s.tres" % data['id'])
			
			slot.add_child(w)
			
			weapons.append(w)
			
			return


func remove_weapon(weapon_name: String):
	for slot in weapon_slots:
		if slot.get_child_count() >= 1:
			if slot.get_child(0).data['name'] == weapon_name:
				weapons.erase(slot.get_child(0))
				slot.get_child(0).queue_free()
				
				return


func set_cam_limits(tl, br):
	$Camera2D.limit_left = tl.x
	$Camera2D.limit_top = tl.y
	$Camera2D.limit_bottom = br.y
	$Camera2D.limit_right = br.x


func _on_hurtbox_area_entered(area):
	$HPBar.value = $Hurtbox.hp
	
	ManagerGame.hp_changed.emit()


func _on_attack_timer_timeout():
	return
	attack()


func _on_player_detect_area_entered(area):
	area.get_parent().queue_free()
	
	ManagerGame.global_world_ref.coins += 1


func _on_hurtbox_death():
	$HPBar.value = $Hurtbox.hp
	ManagerGame.hp_changed.emit()
	
	ManagerGame.game_over.emit()
