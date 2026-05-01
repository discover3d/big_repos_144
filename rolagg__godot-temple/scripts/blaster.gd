extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

func shoot():
	if animation_player.is_playing():
		pass
	else:
		animation_player.play("Kick")
