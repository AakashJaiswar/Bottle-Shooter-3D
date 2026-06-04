extends Node3D

@onready var bullet_counter = $bullet_level_margin/bullet_counter

var YOU_LOSS = preload("res://scenes/you_loss.tscn")

@onready var animation_player = $AnimationPlayer

var total_bullet : int = 3
@onready var player_2_0  : Node = $"player 2_0"
@onready var level_info = $Control/level_info


func _ready():
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	player_2_0.add_bullet(3)
	animation_player.play("changing_enviroment")
	await get_tree().create_timer(5).timeout
	level_info.visible = false


	

func _process(_delta) ->void:
	lossing_game()


	
	
func update_ui() ->void:
	if bullet_counter:
		bullet_counter.text = "Bullet: " + str(total_bullet)
		total_bullet -= 1








func _on_exit_btn_pressed() ->void:
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")


func lossing_game() ->void:
	if total_bullet <= -1 :
		await get_tree().create_timer(6).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)



func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)
