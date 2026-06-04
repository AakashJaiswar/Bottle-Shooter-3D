extends Area3D

var speed : float = 40.0
@onready var bottle_break_sound = $bottle_break_sound


func _process(delta):
	position += global_basis.z * speed * delta
	


func _on_body_entered(body):# ye function bottle ko shoot kare ge tab ye detect karega bullet
	if body.is_in_group("bottle_group"):
		bottle_break_sound.play()
		body.queue_free()
	if body.is_in_group("enemy_group"):
		#await get_tree().create_timer(2).timeout
		if body.has_method("take_damege"):
			body.take_damege(10)
			body.queue_free()
			BgMusic.kill_indicater += 1
		
		
func destroy(): # bullet ko delete kare ge after relesing
	queue_free()
