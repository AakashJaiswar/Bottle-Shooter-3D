extends Control

@onready var loading_progress = $loading_progress
@onready var loading___ = $loading___

var scene_path := "res://scenes/Home_page.tscn"
var total_step := 100
var current_step := 0


func _ready():
	ResourceLoader .load_threaded_request(scene_path)
	#loading_progress.value = 0
	
	
	
func _process(_delta):
	var status = ResourceLoader.load_threaded_get_status(scene_path)
	
	if status == ResourceLoader.THREAD_LOAD_IN_PROGRESS:
		current_step += 1
		var progress = clamp((float(current_step) / total_step ) * 100.0 ,0,100)
		loading_progress.value = progress
		#loading___.text = "Loading... %d" % int(progress)
	
	elif status == ResourceLoader.THREAD_LOAD_LOADED:
		loading_progress.value = 100
		#loading___.text = "Loading... 100%"
		var packed_scene = ResourceLoader.load_threaded_get(scene_path)
		get_tree().change_scene_to_packed(packed_scene)
		#queue_free()
