extends CharacterBody3D

var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var nav_agent: NavigationAgent3D = $NavigationAgent3D
var is_target_set = false

var speed = 5.0
var health = 100

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity.y -= gravity * delta
		
	var next_position = nav_agent.get_next_path_position()
	var current_position = global_transform.origin
	var direction = (next_position - current_position).normalized() * speed
	velocity.x = direction.x
	velocity.z = direction.z
		
	move_and_slide()
	
	if health <= 0:
		queue_free()

func _ready() -> void:
	var sprite: Sprite3D = $Sprite3D
	var textures = []
	var path = "res://textures/emoji/"
	var dir = DirAccess.open(path)
	dir.list_dir_begin()
	var file_name = dir.get_next()
	while file_name != "":
		if !file_name.begins_with(".") and !file_name.ends_with(".import"):
			textures.append(load(path + "/" + file_name))
		file_name = dir.get_next()
	dir.list_dir_end()
	sprite.set_texture(textures[randi() % textures.size()])
