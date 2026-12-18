extends Node2D

var health = 3
var score = 0 

var super_taiyaki_scene = preload("res://Essentials/super_taiyaki.tscn")
var taiyaki_scene = preload("res://Essentials/taiyaki.tscn")
var bad_taiyaki_scene = preload("res://Essentials/bad_taiyaki.tscn")
var time_left = 90

@onready var taiyaki_timer = $taiyaki_timer
@onready var bad_taiyaki_timer = $bad_taiyaki_timer
@onready var super_taiyaki_timer = $super_taiyaki

func normal_update_score():
	score += 1
	$Score.text = "Score: " + str(score)
	if score == 25:
		get_tree().change_scene_to_file("res://Essentials/Win Scene/win_screen_med.tscn")
		
func super_update_score():
	score += 3
	$Score.text = "Score: " + str(score)
	if score == 25:
		get_tree().change_scene_to_file("res://Essentials/Win Scene/win_screen_med.tscn")

func _on_game_timer_timeout() -> void:
	$TimeLeft.text = "Time Left: %d" % time_left
	if time_left == 0:
		get_tree().change_scene_to_file("res://Essentials/win_screen.tscn")
	print(time_left)
	time_left -= 1


func lose_health():
	health -= 1
	$Health.text = "Health: " + str(health)
	print(health)
	if health == 0:
		get_tree().change_scene_to_file("res://Essentials/Lose Scene/lose_screen_med.tscn")

func _on_taiyaki_timer_timeout() -> void:
	var taiyaki = taiyaki_scene.instantiate()
	taiyaki.speed = 200
	taiyaki.position = Vector2(randf_range(-1000, 1825.0), -1150)
	add_child(taiyaki)

func _on_bad_taiyaki_timer_timeout() -> void:
	var bad_taiyaki = bad_taiyaki_scene.instantiate()
	bad_taiyaki.position = Vector2(randf_range(-1000, 1100.0), -1150)
	add_child(bad_taiyaki)


func _on_super_taiyaki_timeout() -> void:
	var super_taiyaki = super_taiyaki_scene.instantiate()
	super_taiyaki.speed = 200
	super_taiyaki.position = Vector2(randf_range(-1000, 1100.0), -650)
	add_child(super_taiyaki)



func _on_super_party_taiyaki_timeout() -> void:
	var super_taiyaki = super_taiyaki_scene.instantiate()
	super_taiyaki.speed = 200
	super_taiyaki.position = Vector2(randf_range(-1000, 1100.0), -650)
	add_child(super_taiyaki)
	taiyaki_timer.paused = true 
	bad_taiyaki_timer.paused = true
	super_taiyaki_timer.paused = true
