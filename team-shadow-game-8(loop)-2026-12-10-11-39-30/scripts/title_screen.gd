extends Control

@export_file("*.tscn") var starting_scene: String
@onready var start_button: Button = $StartButton


func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)

func _on_start_pressed() -> void:
	if starting_scene.is_empty():
		return
	start_button.disabled = true
	PartyManager.player2_enabled = false
	SceneTransition.change_scene(starting_scene)
