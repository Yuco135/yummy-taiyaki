extends Control



func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://Levels/medium.tscn")


func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Essentials/title_screen.tscn")
