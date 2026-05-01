extends StaticBody3D

@onready var paginator = $"../World/NavigationRegion3D/Player/Head/Camera3D/Paginator"
@onready var world = $"../World"

var spirit_message_shown = false

func _on_area_3d_body_entered(body: Node3D) -> void:
	if self.is_visible_in_tree() and body.is_in_group("Player") and not spirit_message_shown:
		paginator.dialogue_point = "the_spirit_message"
		paginator.reading = true
		spirit_message_shown = true
		world.hide()
		
func _physics_process(delta: float) -> void:
	if spirit_message_shown and not paginator.reading:
		get_tree().change_scene_to_file("res://scenes/menu.tscn")
