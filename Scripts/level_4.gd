extends Node3D

@onready var bullet_counter : Node = $bullet_lebel/bullet_counter
var YOU_LOSS = preload("res://scenes/you_loss.tscn")

var total_bullet : int = 3
@onready var bt_1 : Node = $bt_1
@onready var bt_2 : Node = $bt_2

var limit_move : int = 160
var run : bool = true

func _ready() -> void:
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	var player = $"player 2_0"
	player.add_bullet(3)
	

func update_ui() -> void:
	if bullet_counter:
		bullet_counter.text = "Bullet: " + str(total_bullet)
		total_bullet -= 1

func _process(_delta) -> void:
	lossing_game()
	
	
func _physics_process(delta) -> void:
	moving_wall(delta)
	





func _on_exit_btn_pressed() -> void:
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")


func lossing_game() -> void:
	if total_bullet <= -1:
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)
		
func moving_wall(delta) -> void:
	
	if run == true and limit_move <= 160 :
		bt_1.position.x -= 0.5 * delta
		bt_2.position.x += 0.5 * delta
		limit_move -= 1
	if limit_move <= 0:
		run = false
	if run == false:
		bt_1.position.x += 0.5 *delta
		bt_2.position.x -= 0.5 * delta
		limit_move += 1
	if limit_move >= 160:
		run = true


func _on_bt_1_body_entered(body) -> void:
	if body.name == "bullet":
		print("collide")
		body.queue_free()



func _on_bt_2_body_entered(body) -> void:
	if body.name == "bullet":
		print("collide")
		body.queue_free()



func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)
