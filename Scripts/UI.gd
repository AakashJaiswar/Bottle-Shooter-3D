extends Control

var pos_x : float = 15.0

func fire(speed):
	for line in $crosshair/reticle/lines.get_children():
		line.get_node("AnimationPlayer").speed_scale = speed
		line.get_node("AnimationPlayer").stop()
		line.get_node("AnimationPlayer").play("fire")
		


