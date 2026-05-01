extends Node2D


var enemy = ''


func _ready():
	pass


func _on_animated_sprite_2d_animation_finished():
	ManagerGame.global_world_ref.spawn_enemy(enemy, global_position)
	
	queue_free()
