extends Node3D

@onready var caster: StaticBody3D = $NavigationRegion3D/Caster
@onready var paginator = $NavigationRegion3D/Player/Head/Camera3D/Paginator
@onready var teapot: CharacterBody3D = $NavigationRegion3D/teapot
@onready var blaster = $NavigationRegion3D/Player/Head/Camera3D/blaster

func _ready() -> void:
	paginator.dialogue_point = "caster_in_the_temple"
	paginator.reading = true

func _physics_process(delta: float) -> void:
	if paginator.reading == false:
		if is_instance_valid(teapot):
			blaster.show()
			teapot.invasion = true
			if is_instance_valid(caster):
				var emojis = get_tree().get_nodes_in_group("Emojis")
				for emoji in emojis:
					emoji.nav_agent.target_position = caster.global_transform.origin
