extends AudioStreamPlayer

@onready var music = $"."

var kill_indicater : int = 0

func play_music():
	if not music.playing:
		music.play()
		
	
func stop_music():
	if music.playing:
		music.stop()
 
func set_music(stream : AudioStream):
	music.stream = stream
	play_music()
	
	
