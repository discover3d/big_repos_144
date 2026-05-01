extends RayCast3D

@onready var blaster: Node3D = $"../blaster"

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("shoot") and blaster.is_visible_in_tree():
			blaster.shoot()
			
			var coll = self.get_collider()
			if self.is_colliding():
				if coll.is_in_group("Emojis"):
					coll.health -= 50
				if coll.is_in_group("Teapot") and not coll.invincible:
					coll.health -= 50
