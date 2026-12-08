extends Node2D

var score = 0 
var taiyaki_scene = preload("res://Essentials/taiyaki.tscn")


func _on_taiyaki_timer_timeout() -> void:
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.speed = 200
	taiyaki.position = Vector2(randf_range(-500, 1200), -650)
	add_child(taiyaki)

func update_score():
	score += 1
	$Score.text = "Score " + str(score)
		
	if score == 25:
		get_tree().change_scene_to_file("res://Essentials/win_screen.tscn")
		
