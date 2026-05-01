extends Node2D


func _ready():
	var rand_x = randf_range(global_position.x - 16, global_position.x + 16)
	
	var orig_pos = global_position
	
	var dur = .2
	
	var t = create_tween().set_parallel()
	t.tween_property(self, 'global_position:y', orig_pos.y - 16, dur)
	t.tween_property(self, 'global_position:y', orig_pos.y + 16, dur).set_delay(dur).set_trans(Tween.TRANS_BOUNCE).set_ease(Tween.EASE_OUT)
	t.tween_property(self, 'global_position:x', rand_x, .3)
