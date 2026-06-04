extends Node3D # ye bottle container node ka script hai level 3 ka 

var YOU_WIN = preload("res://scenes/you_win.tscn")




func _process(_delta):
	if get_child_count() == 0 : # ye level 4 ka hai - level 4 unlock hoga
		Global.level_clear = 4
		Global.level_changer = 4
		Global.check_and_save_data()
		await get_tree().create_timer(1).timeout
		BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
		BgMusic.stop_music()
		get_tree().change_scene_to_packed(YOU_WIN)
		
		
		
		
		
