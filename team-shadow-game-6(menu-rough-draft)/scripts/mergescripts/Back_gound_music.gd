extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if BackgroundMusic.Music_Player:
		BackgroundMusic.Music_Player.stream = load("res://song/Forest theme 2.wav")
		BackgroundMusic.Music_Player.play()

		
		BackgroundMusic.Music_Player.stop()
		
		BackgroundMusic.Music_Player.volume_db = 0.0
		BackgroundMusic.Music_Player.pitch_scale = 1.0
