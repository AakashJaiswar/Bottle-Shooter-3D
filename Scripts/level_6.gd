extends Node3D

@onready var bullet_counter : Node = $bullet_lebel/bullet_counter
var YOU_LOSS = preload("res://scenes/you_loss.tscn")



@onready var bottle_level_1 = $bottle_container/bottle_level_1
@onready var bottle_2 =  $bottle_container/Bottle_2
@onready var bottle_3 = $bottle_container/bottle_3



var counter : bool = false
var limit_move : int = 10
var total_bullet : int = 4
@onready var player_2_0  : Node = $"player 2_0"
var is_there : bool = true
var is_there_2 : bool = true
var is_there_3 : bool = true
var run: bool = true

func _ready():
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	player_2_0.add_bullet(4)


	

func _process(delta) ->void:
	lossing_game()
	floating_bottle(delta)

	
	
func update_ui() ->void:
	if bullet_counter:
		bullet_counter.text = "Bullet: " + str(total_bullet)
		total_bullet -= 1

func floating_bottle(delta) -> void:
	if is_there == true:
		if $bottle_container/bottle_level_1 and $bottle_container/bottle_level_1.is_inside_tree() and is_there == true:
			if limit_move <= 200 and run == true:
				bottle_level_1.position.y -= 2 * delta
				limit_move -= 1
			if limit_move <= 0:
				run = false
			if run == false :
				bottle_level_1.position.y += 2 * delta
				limit_move += 1
			if limit_move >= 200:
				run = true
		else:
			is_there = false
	if is_there == false:
		is_there = false
	
	if is_there_2 == true:
		if $bottle_container/Bottle_2 and $bottle_container/Bottle_2.is_inside_tree() and is_there_2 == true:
			if limit_move <= 200 and run == true:
				bottle_2.position.y -= 2 * delta
				limit_move -= 1
			if limit_move <= 0:
				run = false
			if run == false :
				bottle_2.position.y += 2 * delta
				limit_move += 1
			if limit_move >= 200:
				run = true
		else:
			is_there_2 = false
	if is_there_2 == false:
		is_there_2 = false
		
	if is_there_3 == true:
		if $bottle_container/bottle_3 and $bottle_container/bottle_3.is_inside_tree() and is_there_3 == true:
			if limit_move <= 200 and run == true:
				bottle_3.position.y -= 2 * delta
				limit_move -= 1
			if limit_move <= 0:
				run = false
			if run == false :
				bottle_3.position.y += 2 * delta
				limit_move += 1
			if limit_move >= 200:
				run = true
		else:
			is_there_3 = false
	if is_there_3 == false:
		is_there_3 = false

	
	
	pass






func _on_exit_btn_pressed() ->void:
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")


func lossing_game() ->void:
	if total_bullet <= -1:
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)




	
	
	


func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)
