extends Control

@onready var paginator: Node3D = $Paginator

func _ready() -> void:
	paginator.dialogue_point = "armageddon"
	paginator.reading = true

func _physics_process(delta: float) -> void:
	if not paginator.reading:
		get_tree().change_scene_to_file("res://scenes/root_node.tscn")
		
func _unhandled_input(event):
	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	elif event.is_action_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
