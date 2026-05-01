extends Node2D

@export var damage = 5.0
@export var attack_speed = .2

var data
var weapon_name = ''

func _ready():
	$Timer.wait_time = data['attack_speed']


func _physics_process(delta):
	pass


func activate(pos):
	var b = load("res://actors/objs/Bullet.tscn")
	ManagerGame.global_world_ref.spawn_bullet(b, global_position, pos,data['damage'])
	
	Sfx.get_node("Fire").play()


func _on_timer_timeout():
	var target
	var closest = ManagerGame.global_world_ref.get_closest()
	
	if closest:
		target = closest.global_position
	else:
		return
	
	if target:
		look_at(target)
		
		activate(target)
