extends Control


var min_time = 2.0
var tick = 0.0

var path

func _ready():
	set_physics_process(false)
	
	hide()


func _physics_process(delta):
	var e = ResourceLoader.load_threaded_get_status(path, [1])
	
	tick += delta
	
	if e == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		pass
#		$VBoxContainer/ProgressBar.value = ResourceLoader.thread
	elif e == ResourceLoader.THREAD_LOAD_LOADED and tick >= min_time:
		var res = ResourceLoader.load_threaded_get(path)
		var i = res.instantiate()
		get_tree().root.add_child(i)
		
		tick = 0.0
		set_physics_process(false)
		hide()


func load_scene(path: String):
	show()
	self.path = path
	ResourceLoader.load_threaded_request(path)
	
	get_tree().root.get_child(-1).queue_free()
	
	set_physics_process(true)
