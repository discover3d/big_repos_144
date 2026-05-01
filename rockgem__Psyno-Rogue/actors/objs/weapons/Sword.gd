extends Node2D

@onready var sprite = $Sprite2D
@onready var hitbox = $Area2D

func _ready():
	sprite.offset.y -= sprite.get_rect().size.y / 2


func activate():
	$Area2D/CollisionShape2D.set_deferred('disabled', false)
	
	var t = create_tween().set_parallel()
	t.tween_property(sprite, 'position:x', 32, .2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	t.tween_property(sprite, 'position:x', 0.0, .2).set_delay(.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	
	t.tween_property(hitbox, 'position:x', 32, .2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	t.tween_property(hitbox, 'position:x', 13, .2).set_delay(.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	
	await t.finished
	$Area2D/CollisionShape2D.set_deferred('disabled', true)
