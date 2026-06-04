extends Control

@onready var animation_player = $AnimationPlayer

func _ready():
	animation_player.play("you win ")
	
	



func _on_exit_btn_pressed():
	SceneChanger.change_scene("select_level")



func _on_next_level_btn_pressed():
	if Global.level_changer == 2:
		SceneChanger.change_scene("Level_2")
	if Global.level_changer == 3:
		SceneChanger.change_scene("Level_3")
	if Global.level_changer == 4:
		SceneChanger.change_scene("Level_4")
	if Global.level_changer == 5:
		SceneChanger.change_scene("Level_5")
	if Global.level_changer == 6:
		SceneChanger.change_scene("Level_6")
	if Global.level_changer == 7:
		SceneChanger.change_scene("Level_7")
	if Global.level_changer == 8:
		SceneChanger.change_scene("Level_8")
	if Global.level_changer == 9:
		SceneChanger.change_scene("Level_9")
	if Global.level_changer == 10:
		SceneChanger.change_scene("Level_10")
	
	
