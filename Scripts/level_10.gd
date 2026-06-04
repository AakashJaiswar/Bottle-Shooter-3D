extends Node3D

@export var enemy_scene : PackedScene
@export var player : Node3D
var YOU_LOSS = preload("res://scenes/you_loss.tscn")

@onready var kill_counter = $kill_counter
@onready var enemy_spawner_contener = $enemy_spawner_contener

@onready var bullet_counter = $bullet_level_margin/bullet_counter
@onready var animation_player = $AnimationPlayer
@onready var enemy_spawner_timer_wave_2 = $enemy_spawner_timer_wave_2
@onready var wave_2_label = $wave_2_label
@onready var wave_3_label = $wave_3_label
@onready var health_bar = $health_Bar

var wave_1 : int = 50 # ye first wave ke liye counter hai 
var wave_2 : int = 50 # ye second wave ke liye counter hai 
var wave_3 : int = 50 # ye third wave ke liye counter hai 
var wave_2_on : bool = false # ye wave 2 jab on hoga tab triger hoga
var wave_3_on : bool = false # ye wave 3 jab on hoga tab triger hoga 

var killed : int = 0
var change_wave : bool = false # ye wave 1 ko 2 me change karega 
var change_wave_2 : bool = false # ye wave 2 ko 3 me change karega 




func _ready() -> void:
	BgMusic.set_music(preload("res://Assets/puzzle-game-loop-bright-casual-video-game-music-249201.mp3"))
	BgMusic.play_music()
	player.add_bullet(10000000000000000)
	player.rotation.x = 180
	
func update_ui() -> void:
	if bullet_counter:
		bullet_counter.add_theme_font_size_override("font_size",30)
		bullet_counter.text = "Bullet : " + str("infinite")
	#
func _process(delta):
	kill_counter.text = "kill" + ":" + str(BgMusic.kill_indicater)
	health_bar.value += 0.5 * delta
	wave_change_2()
	game_over()
	pass
	
	




func _on_exit_btn_pressed() -> void:
	BgMusic.set_music(preload("res://Assets/game-music-loop-2-144037.mp3"))
	BgMusic.stop_music()
	SceneChanger.change_scene("select_level")
	
func enemy_spawner():
	var enemy = enemy_scene.instantiate()
	enemy.rotation.y = 160
	enemy.position = Vector3(randf_range(-20,20),0,30)
	enemy.player = player
	enemy_spawner_contener.add_child(enemy)

func _on_enemy_spawner_timer_timeout(): # ye 3 second wale enemy ko spawen kar raha hai 
	if wave_1 <= 50 and wave_2_on == false:
		wave_1 -=1
		enemy_spawner()
		
	
		
		
func wave_change_2() -> void :
	if wave_1 <= 0:
		wave_2_on = true
		if enemy_spawner_contener.get_child_count() == 0 and change_wave == false:
			animation_player.play("WAVE_2")
			await get_tree().create_timer(4).timeout
			wave_2_label.visible = false
			change_wave = true

		
	if wave_2 <= 0 :
		wave_3_on = true
		if enemy_spawner_contener.get_child_count() == 0 and change_wave_2 == false:
			await get_tree().create_timer(4).timeout
			wave_3_label.visible = false
			change_wave_2 = true




func _on_enemy_spawner_timer_wave_2_timeout(): # ye 2 second wale enemy ko spawen kar raha hai 
	if change_wave == true and wave_2 <= 50 and wave_3_on == false:
		wave_2 -= 1
		enemy_spawner()

func _on_enemy_spawner_timer_wave_3_timeout(): # ye 1 second wale enemy ko spawen kar raha hai 
	if change_wave_2 == true and wave_3 <= 50 and wave_3_on == true:
		wave_3 -= 1
		enemy_spawner()


func _on_player_damage_area_body_entered(body):
	if body.is_in_group("enemy_group"):
		health_bar.value -= 50
		body.queue_free()
		
func game_over() -> void:
	if health_bar.value <= 0 :
		await get_tree().create_timer(2).timeout
		get_tree().change_scene_to_packed(YOU_LOSS)


func _on_fire_btn_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			$"player 2_0/playerglb/AnimationPlayer".play("Armature|mixamo_com|Layer0")
			$"player 2_0".shoot_bullet()
			$"player 2_0/playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun/UI".fire(10)

