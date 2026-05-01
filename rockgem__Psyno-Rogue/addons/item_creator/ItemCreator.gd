@tool
extends EditorPlugin


var main


func _enter_tree():
	main = load("res://addons/item_creator/editor/Main.tscn").instantiate()
	get_editor_interface().get_editor_main_screen().add_child(main)
	_make_visible(false)


func _exit_tree():
	if main:
		main.queue_free()


func _has_main_screen():
	return true


func _make_visible(visible):
	if main:
		main.visible = visible


func _get_plugin_name():
	return "Items"


func _get_plugin_icon():
	return get_editor_interface().get_base_control().get_theme_icon("Node", "EditorIcons")
