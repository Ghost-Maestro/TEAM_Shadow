extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.stream = load("res://song/Forest theme 2")
	$AudioStreamPlayer.play()
