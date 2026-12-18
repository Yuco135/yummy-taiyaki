extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Essentials/tutorial.tscn")


func _on_levels_pressed() -> void:
	get_tree().change_scene_to_file("res://Essentials/levels.tscn")
