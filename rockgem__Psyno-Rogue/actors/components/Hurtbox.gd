extends Area2D

signal death


@export var hp = 1.0
@export var free_on_death = true

@onready var parent = get_parent()


func _on_area_entered(area):
	hit(area.get_parent().damage)
	
	area.get_parent().queue_free()


func hit(damage):
	var r = randi() % 3
	match r:
		0: Sfx.get_node("Hit").play()
		1: Sfx.get_node("Hit2").play()
		2: Sfx.get_node("Hit3").play()
	
	hp -= damage
	
	parent.hit()
	
	ManagerGame.global_world_ref.spawn_df(damage, global_position)
	
	if hp <= 0:
		death.emit()
		if free_on_death:
			parent.queue_free()
