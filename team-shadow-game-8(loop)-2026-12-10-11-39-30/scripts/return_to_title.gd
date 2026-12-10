extends Area2D

@export_file("*.tscn") var title_scene: String
var is_returning: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
	if is_returning or SceneTransition.is_transitioning:
		return
	if title_scene.is_empty():
		return
	is_returning = true
	SceneTransition.change_scene(title_scene)
