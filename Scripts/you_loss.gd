extends Control

@onready var animation_player = $AnimationPlayer


func _ready():
	animation_player.play("up")
	pass



func _on_exit_btn_pressed():
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")
