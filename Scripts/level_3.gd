extends Node3D


@onready var bottle_level_1 : Node = $bottle_container/bottle_level_1
@onready var timer_displayers : Node = $timer_displayers
@onready var bottle_level_2 : Node = $bottle_container/bottle_level_2
@onready var animation_player: Node= $AnimationPlayer
@onready var player_2_0 : Node = $"player 2_0"
@onready var bullet_counter : Node = $bullet_lebel/bullet_counter


var YOU_LOSS = preload("res://scenes/you_loss.tscn")

var total_bullet : int = 4
var limit_move : int = 10 
var limit_move_x : int = 10
var time = 30
var timer_start : bool = false

var run : bool = true #move bottle in both derection
var run_x : bool = true #move bottle in both derection
var is_there : bool = true #for checking bottle is exsitng or not in SceneTree.
var is_there_2 :bool = true #for checking bottle is exsitng or not in SceneTree.

func _ready() -> void:
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	timer_displayers.text = str("Time : ") + str(time)
	var player = $"player 2_0"
	player.add_bullet(4)
	
func _on_waring_play_btn_pressed() -> void:
	animation_player.play("fade_out")
	$level_warning.visible = false
	$waring_play_btn.visible = false
	
func _on_animation_player_animation_finished(_anima) -> void:
	$level_warning.queue_free()
	$waring_play_btn.queue_free()
	$ColorRect.queue_free()
	await get_tree().create_timer(0.5).timeout
	timer_start = true
	
	
func update_ui() -> void:
	if bullet_counter:
		bullet_counter.text = "Bullet: " + str(total_bullet)
		print("ui updated:" , total_bullet)
		total_bullet -= 1
		
		
		
func _process(delta) -> void:
	moving_bottle()
	if timer_start:
		time -= 1 * delta
		timer_displayers.text = str("Time : ") + str(floor(time))
	lossing_game()





	
func moving_bottle() -> void: # ye function bottle ko move karega or check kare ga wo SceneTree me hai ya nhi...
	if is_there == true:
		if $bottle_container/bottle_level_1 and $bottle_container/bottle_level_1.is_inside_tree() and is_there == true:
			if limit_move <= 100 and run == true:
				bottle_level_1.position.x += 1 * get_process_delta_time()
				limit_move -= 1
			if limit_move <= 0:
				run = false
			if run == false :
				bottle_level_1.position.x -= 1 * get_process_delta_time()
				limit_move += 1
			if limit_move >= 100:
				run = true
		else:
			is_there = false
	if is_there == false:
		is_there = false
	
	
	if is_there_2 == true:
		if $bottle_container/bottle_level_2 and $bottle_container/bottle_level_2.is_inside_tree() and is_there_2 == true:
			if limit_move_x <= 50 and run_x == true:
				bottle_level_2.position.x += 1 * get_process_delta_time()
				limit_move_x -= 1
			if limit_move_x <= 0:
				run_x = false
			if run_x == false :
				bottle_level_2.position.x -= 1 * get_process_delta_time()
				limit_move_x += 1
			if limit_move_x >= 50:
				run_x = true
		else:
			is_there_2 = false
	if is_there_2 == false:
		is_there_2 = false

func lossing_game() -> void:
	if time <= 0:
		get_tree().change_scene_to_packed(YOU_LOSS)
	if total_bullet <= -1:
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)




func _on_exit_btn_pressed():
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")


func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)
