extends CharacterBody3D

@onready var world: Node3D = $"../.."

@onready var wanderTo: Vector3 = global_transform.origin
var speed = 5

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var paginator = $"../Player/Head/Camera3D/Paginator"

@onready var irondoor: StaticBody3D = $"../../../irondoor"
@onready var caster: StaticBody3D = $"../Caster"

var emoji_preload = preload("res://scenes/emoji.tscn")

var invasion = false
var health = 100
var phase = 1
var total_phases = 3
var emoji_spawn_counter = 0
var emoji_spawn_max = 5
var invincible = true

func _physics_process(delta: float) -> void:
	velocity = (wanderTo - global_transform.origin).normalized() * speed
	move_and_slide()
	
	if health <= 0:
		if phase >= total_phases:
			paginator.dialogue_point = "teapot_is_dead"
			paginator.reading = true
			invasion = false
			caster.queue_free()
			irondoor.show()
			queue_free()
		else:
			phase += 1
			health = 100
			invincible = true
			emoji_spawn_counter = 0

func _on_wander_timer_timeout() -> void:
	if invasion:
		if emoji_spawn_counter < emoji_spawn_max:
			wanderTo = Vector3(randf_range(-8,8), 10, randf_range(-380,-360))
			spawnEmoji()
			emoji_spawn_counter += 1
		else:
			wanderTo = Vector3(global_transform.origin.x, 2, global_transform.origin.z)
			invincible = false
	
func spawnEmoji() -> void:
	var emoji = emoji_preload.instantiate()
	emoji.position = global_transform.origin - Vector3(0,2,0)
	world.add_child(emoji)
	animation_player.play("Pour")
