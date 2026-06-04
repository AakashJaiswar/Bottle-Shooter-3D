extends Node3D

@onready var bullet_counter : Node = $bullet_lebel/bullet_counter
var YOU_LOSS = preload("res://scenes/you_loss.tscn")

@onready var moving_plate : Node  = $bottle_container/moving_plate

var total_bullet : int = 3
@onready var player_2_0  : Node = $"player 2_0"
var max_move : int = 100
var min_move : int = 1

# Below line of Variable is for rotation of mesh 
var rotation_speed : float = 5.0
var min_speed :float = 50.0
var max_speed : float = 100.0
var change_interval : float = 1.0
var time_since_last_chage : float = 0.0
var direction : int = 1
  

func _ready():
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	player_2_0.add_bullet(3)


	

func _process(delta) ->void:
	randamize_moving(delta)
	lossing_game()

func randamize_moving(delta):
	moving_plate.rotate_y(deg_to_rad(rotation_speed * direction * delta))
	time_since_last_chage += delta
	if time_since_last_chage >= change_interval:
		time_since_last_chage = 0.0
		change_rotation_speed()
		
		
func change_rotation_speed():
	rotation_speed = randf_range(min_speed , max_speed)
	if randf() < 0.5 :
		direction = 1
	else:
		direction =-1
	

	
	
	
func update_ui() ->void:
	if bullet_counter:
		bullet_counter.text = "Bullet: " + str(total_bullet)
		total_bullet -= 1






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
