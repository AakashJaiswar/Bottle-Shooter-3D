extends CharacterBody3D

@onready var  BULLET = preload("res://scenes/bullet.tscn")

@onready var fire_gun = $playerglb/Armature/Skeleton3D/BoneAttachment3D/fire_gun
@onready var shoot_sound = $shoot_sound

@onready var node_3d = $Node3D

var total_bullet : int = 0

#@export var look_sensitivity : float = 0.3
@export var smoothing : float = 8.0
@export var max_pitch : int = 30
@export var min_pitch : int = -30


var yaw : float = 0.0
var pitch : float = 0.0
var target_rotation : Vector2 = Vector2.ZERO
var current_rotation : Vector2 = Vector2.ZERO


var dragging : bool = false
var last_touch_position : Vector2 = Vector2.ZERO
var drag_finger_index = 1


func add_bullet(amount : int):
	total_bullet += amount
	get_parent().update_ui()
	
func shoot_bullet():
	if total_bullet > 0:
		var bullet = BULLET.instantiate()
		bullet.global_transform = node_3d.global_transform
		get_node("bullet_container").add_child(bullet)
		shoot_sound.play()
		total_bullet -= 1
		get_parent().update_ui()
		
	



func _process(delta):
	current_rotation = current_rotation.lerp(target_rotation , delta * smoothing)
	rotation_degrees.y = current_rotation.y
	rotation_degrees.x = current_rotation.x 
		





func _on_texture_rect_gui_input(event):
	if event is InputEventScreenTouch:
		if event.pressed :
			dragging = true
			last_touch_position = event.position
			drag_finger_index = event.index

	elif event is InputEventScreenDrag:
		if dragging and event.index == drag_finger_index:
			var delta = event.position - last_touch_position
			last_touch_position = event.position
			target_rotation.x += delta.y * Global.look_senstivity * 0.5
			target_rotation.y -= delta.x * Global.look_senstivity * 0.5
			#target_rotation.x += delta.y * look_sensitivity * 0.5
			#target_rotation.y -= delta.x * look_sensitivity * 0.5
		#
	target_rotation.x = clamp(target_rotation.x , min_pitch,max_pitch)
