extends Control


func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://medium.tscn")


func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://title_screen.tscn")
