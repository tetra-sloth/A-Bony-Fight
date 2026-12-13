extends AudioStreamPlayer

const track = preload("res://Audio/13 - Decisive Battle 1 - Don't Be Afraid.wav")

func play_music(music: AudioStream, volume := -10.0):
	if stream == music and self.playing:
		return
	stream = music
	volume_db = volume
	self.play()

func start():
	play_music(track)
