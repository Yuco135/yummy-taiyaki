extends Control


func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/secret_level.tscn")


func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://Essentials/title_screen.tscn")





func _on_next_level_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/hard.tscn")
