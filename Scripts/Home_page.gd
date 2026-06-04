extends CanvasLayer


@onready var play_btn = $bg_play_btn/Play_btn

var LEVELS = preload("res://scenes/levels.tscn")

func _ready() -> void:
	BgMusic.play_music()
	
	pass



func _on_play_btn_pressed():
	get_tree().change_scene_to_packed(LEVELS)
