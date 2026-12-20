extends Control


	
func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Essentials/title_screen.tscn")

func _on_easy_level_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/easy.tscn")

func _on_medium_level_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/medium.tscn")

func _on_hard_level_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/hard.tscn")
