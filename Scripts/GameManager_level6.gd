extends Node3D # ye bottle container node ka script hai level 6 ka 

var YOU_WIN = preload("res://scenes/you_win.tscn")




func _process(_delta):
	if get_child_count() == 0 : # ye level 7 ko unlock karega... 
		Global.level_clear = 7
		Global.level_changer = 7
		Global.check_and_save_data()
		await get_tree().create_timer(1).timeout
		get_tree().change_scene_to_packed(YOU_WIN)
		BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
		BgMusic.stop_music()
		
		
		
		
		
