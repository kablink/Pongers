extends Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	AudioPlayer._play_music_level()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/modes_menu.tscn")


func _on_tutorial_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/tutorial_screen.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()
