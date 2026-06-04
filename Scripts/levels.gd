extends Control

@onready var _2 = $"levels/level_container/2"
@onready var _3 = $"levels/level_container/3"
@onready var _4 = $"levels/level_container/4"
@onready var _5 = $"levels/level_container/5"
@onready var _6 = $"levels/level_container/6"
@onready var _7 = $"levels/level_container/7"
@onready var _8 = $"levels/level_container/8"
@onready var _9 = $"levels/level_container/9"
@onready var _10 = $"levels/level_container/10"
@onready var setting_button = $setting_button

@onready var level_not_clear_warning = $level_not_clear_warning
@onready var setting_menu_bg = $setting_menu_bg
@onready var look_senstivity = %look_senstivity

@onready var minus_btn = $setting_menu_bg/minus_btn
@onready var plus_btn = $setting_menu_bg/plus_btn


var LEVEL_1 = preload("res://scenes/level_1.tscn")
var LEVEL_2 = preload("res://scenes/level_2.tscn")
var LEVEL_3 = preload("res://scenes/level_3.tscn")
var LEVEL_4 = preload("res://scenes/level_4.tscn")
var LEVEL_5 = preload("res://scenes/level_5.tscn")
var LEVEL_6 = preload("res://scenes/level_6.tscn")
var LEVEL_7 = preload("res://scenes/level_7.tscn")
var LEVEL_8 = preload("res://scenes/level_8.tscn")
var LEVEL_9 = preload("res://scenes/level_9.tscn")
var LEVEL_10 = preload("res://scenes/level_10.tscn")
var not_clear_pre : bool  #this variable works as when we clear previous level it will true...
var first_time_load : bool = false


func _ready():
	BgMusic.play_music()
	Global.load_data()
	print(Global.cleard)
	print(Global.level_clear)
	# Below Global_cleard changes the texture of every level.
	if Global.cleard >= 2:
		print(Global.cleard)
		print(Global.level_clear)
		_2.texture_normal = preload("res://Assets/levels_btn_image/2.png")
	if Global.cleard >= 3:
		print(Global.cleard)
		print(Global.level_clear)
		_3.texture_normal = preload("res://Assets/levels_btn_image/3.png")
	if Global.cleard >= 4:
		print(Global.cleard)
		print(Global.level_clear)
		_4.texture_normal = preload("res://Assets/levels_btn_image/4.png")
		
	if Global.cleard >= 5:
		print(Global.cleard)
		print(Global.level_clear)
		_5.texture_normal = preload("res://Assets/levels_btn_image/5.png")
	if Global.cleard >= 6:
		print(Global.cleard)
		print(Global.level_clear)
		_6.texture_normal = preload("res://Assets/levels_btn_image/6.png")
		
	if Global.cleard >= 7:
		print(Global.cleard)
		print(Global.level_clear)
		_7.texture_normal = preload("res://Assets/levels_btn_image/7.png")
		
	if Global.cleard >= 8:
		print(Global.cleard)
		print(Global.level_clear)
		_8.texture_normal = preload("res://Assets/levels_btn_image/8.png")
	
	if Global.cleard >= 9:
		print(Global.cleard)
		print(Global.level_clear)
		_9.texture_normal = preload("res://Assets/levels_btn_image/9.png")
	if Global.cleard >= 10:
		print(Global.cleard)
		print(Global.level_clear)
		_10.texture_normal = preload("res://Assets/levels_btn_image/10.png")
	pass
	
	

	



func _on_1__pressed():
	BgMusic.stop_music()
	get_tree().change_scene_to_packed(LEVEL_1)
	

func _on_2_pressed():
	if Global.cleard >= 2 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_2)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false

	


func _on_3_pressed():
	if Global.cleard >= 3 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_3)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false

	

func _on_4_pressed():
	if Global.cleard >= 4 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_4)
	if  not_clear_pre == false :
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false
	

func _on_5_pressed():
	if Global.cleard >= 5 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_5)
	if  not_clear_pre == false :
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false
	


func _on_6_pressed():
	if Global.cleard >= 6 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_6)
	if  not_clear_pre == false :
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false
	
	
	
	
func _on_7_pressed():
	if Global.cleard >= 7 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_7)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false

	
	


func _on_8_pressed():
	if Global.cleard >= 8 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_8)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false
	
	
	


func _on_9_pressed():
	if Global.cleard >= 9 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_9)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false



func _on_10_pressed():
	if Global.cleard >= 10 :
		not_clear_pre = true
		get_tree().change_scene_to_packed(LEVEL_10)
	if  not_clear_pre == false:
		level_not_clear_warning.visible = true
		await get_tree().create_timer(1).timeout
		level_not_clear_warning.visible = false
		
		
func _on_exit_btn_pressed():
	SceneChanger.change_scene("homepage")



func _on_setting_button_pressed():
	setting_menu_bg.visible = true
	Global.load_data()
	look_senstivity.value = Global.look_senstivity
	
	
	print(Global.look_senstivity)
	
	
func _on_minus_btn_pressed():
	Global.look_senstivity -= 0.1
	look_senstivity.value = Global.look_senstivity


func _on_plus_btn_pressed():
	Global.look_senstivity += 0.1
	look_senstivity.value = Global.look_senstivity
	
func _on_cut_btn_pressed():
	setting_menu_bg.visible = false
	Global.save_data()
	print(Global.look_senstivity)
	
	
	
