extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_classic_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_(background).tscn")


func _on_hell_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/hell_mode.tscn")


func _on_cozy_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/cozy_mode.tscn")


func _on_icy_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/icy_mode.tscn")


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/welcome_screen.tscn")
