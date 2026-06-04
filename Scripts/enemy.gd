
#class_name enemy
extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
@onready var animation_player = $"character-ghost2/AnimationPlayer"
var do : bool 
@export var player : Node3D
@export var speed : float = 2.0
var health = 30

func _physics_process(_delta):
	var direction = (player.global_position - global_position).normalized()
	velocity = direction * speed
	animation_player.play("walk")
	move_and_slide()
	
func _process(_delta):
	#take_damege(10)
	pass
	
	
func take_damege(_amount):
	animation_player.play("die")
	#health -= amount
	#if health <= 0:
		#queue_free()
