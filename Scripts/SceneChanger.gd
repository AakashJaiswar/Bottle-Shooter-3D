extends Node

var Scenes = {
	"homepage":
		"res://scenes/Home_page.tscn" ,
	"select_level":
		"res://scenes/levels.tscn" ,
	"Level_1": #2
		"res://scenes/level_1.tscn",
	"Level_2":#3
		"res://scenes/level_2.tscn",
	"Level_3":#4
		"res://scenes/level_3.tscn",
	"Level_4":#5
		"res://scenes/level_4.tscn",
	"Level_5":#6
		"res://scenes/level_5.tscn",
	"Level_6":#7
		"res://scenes/level_6.tscn",
	"Level_7":#8
		"res://scenes/level_7.tscn",
	"Level_8":#9
		"res://scenes/level_8.tscn",
	"Level_9":#10
		"res://scenes/level_9.tscn",
	"Level_10":#10
		"res://scenes/level_10.tscn"
		
		
}

var scene_stack :Array = []
var current_scene_key : String = "homepage"

func safe_load(scene_path : String) -> PackedScene:
	if typeof(scene_path) == TYPE_STRING:
		var packed_scene = load(scene_path)
		if packed_scene and packed_scene is PackedScene:
			return packed_scene
			
	print("Failed to load")
	return null
	
#Function to change the Scene
func change_scene(scene_key : String) :
	
	if Scenes.has(scene_key):
		#var current_scene = get_tree().current_scene
		scene_stack.append(current_scene_key)
		
			
		var scene_path = Scenes[scene_key]
		#var new_scene = load(new_scene_path).get_instance_id()
		var new_scene = safe_load(scene_path).instantiate()
		if new_scene:
			get_tree().current_scene.queue_free()
			get_tree().root.add_child(new_scene)
			get_tree().current_scene = new_scene
			current_scene_key = scene_key
		else:
			print("failed to load scene:" ,scene_key)
	else :
		print("scene key not found !!!")
			
			
			
			
func go_back():
	if scene_stack.size() > 0:
		var previous_scene_key = scene_stack.pop_back()
		
		if Scenes.has(previous_scene_key):
			print(previous_scene_key)
			var previous_scene_path = Scenes[previous_scene_key]
			var previous_scene = safe_load(previous_scene_path).instantiate()
			
			#var previous_scene = previous_scene_path.instantiate()
			if previous_scene:
				get_tree().current_scene.queue_free()
				get_tree().root.add_child(previous_scene)
				get_tree().current_scene = previous_scene
				current_scene_key = previous_scene_key
			else :
				print("failed to instance...")
			
		else:
			print("failed to load")
			
	else:
		print("no scene has to navigate ")
		
		
		
func clear_history():
	scene_stack.clear()
