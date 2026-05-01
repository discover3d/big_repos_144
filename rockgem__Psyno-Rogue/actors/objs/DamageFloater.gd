extends Node2D


func _ready():
	var t = create_tween()
	t.tween_property(self, 'position:y', position.y - 16, .3)
	
	await t.finished
	queue_free()
