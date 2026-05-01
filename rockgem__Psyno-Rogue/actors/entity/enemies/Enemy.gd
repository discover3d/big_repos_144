extends CharacterBody2D


@onready var sprite = $Sprite2D
@onready var anim = $AnimationPlayer

var damage = 1.0

var move_speed = 100.0

var is_locked = false

func _physics_process(delta):
	var dif = global_position.direction_to(ManagerGame.global_player_ref.global_position)
	
	if dif.x < -0.5:
		sprite.flip_h = true
	else:
		sprite.flip_h = false
	
#	global_position += dif * move_speed * delta
	
	velocity = dif * move_speed
	
	move_and_slide()


func hit():
	anim.play("hit")
	
	var o = load("res://actors/objs/HitEffect.tscn")
	ManagerGame.global_world_ref.spawn_obj(o, global_position)
	
	await anim.animation_finished
	anim.play("run")


func _on_hurtbox_death():
	var o = load("res://actors/objs/EXPOrb.tscn")
	ManagerGame.global_world_ref.spawn_obj(o, global_position)
	
	ManagerGame.global_world_ref.xp += 1
