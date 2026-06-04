extends Node3D


@onready var bullet_counter = $bullet_level_margin/bullet_counter
@onready var bottle_level_1 = $bottle_container/bottle_level_1
@onready var bottle_3 = $bottle_container/bottle_3
@onready var bottle_2 = $bottle_container/Bottle_2

@onready var barrier = $barrier
@onready var level_warning = $level_warning


var YOU_LOSS = preload("res://scenes/you_loss.tscn")
@onready var time_counter = $time_counter


var total_bullet : int = 4
var counter = 10
var timer_start : bool = true
var is_there : bool = true
var is_there_2 : bool = true
var is_there_3 : bool = true
var touch_ground : bool  = false



func _ready() -> void:
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	var player = $"player 2_0"
	player.add_bullet(4)
	await get_tree().create_timer(2).timeout
	level_warning.visible = false

func _process(delta) -> void:
	if level_warning.visible == false:
		if timer_start:
			counter -= 1 * delta
			time_counter.text = str(floor(counter))
		if counter < 0:
			counter = 0
			time_counter.text = str(floor(counter))
			falling_down(delta)
	lossing_game()


func update_ui() -> void:
	if bullet_counter:
		bullet_counter.text = "Bullet : "+str(total_bullet)
		total_bullet -= 1
	




func _on_exit_btn_pressed() -> void:
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")
	
func lossing_game() -> void:
	if touch_ground:
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)
	if total_bullet <= -1:
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)
		
func falling_down(delta) -> void:
	if is_there == true: # this is for bottle one node !!!
		if $bottle_container/bottle_level_1 and $bottle_container/bottle_level_1.is_inside_tree():
			bottle_level_1.position.y -= 1 * delta
		else:
			is_there = false
	if is_there == false:
		is_there = false
		
	if is_there == true:
		if bottle_level_1.position.y <= 1.764:
			touch_ground = true

	if is_there_2 == true: # this is for bottle two node !!
		if $bottle_container/Bottle_2 and $bottle_container/Bottle_2.is_inside_tree():
			bottle_2.position.y -= 0.6 * delta
		else:
			is_there_2 = false
	if is_there_2 == false:
		is_there_2 = false
		
	if is_there_2 == true:
		if bottle_2.position.y <= 1.598:
			touch_ground = true
		
		
	if is_there_3 == true: # this is for third bottle node !!
		if $bottle_container/bottle_3 and $bottle_container/bottle_3.is_inside_tree():
			bottle_3.position.y -= 0.6 * delta
		else:
			is_there_3 = false
	if is_there_3 == false:
		is_there_3 = false
	if is_there_3 == true:
		if bottle_3.position.y <= 1.855:
			touch_ground = true
			

	


	



func _on_barrier_body_entered(body) -> void:
	if body.name == "bullet":
		body.queue_free()


func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)
