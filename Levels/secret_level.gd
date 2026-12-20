extends Node2D

var health = 3
var score = 0 

@onready var animation = $Burning_lava/AnimationPlayer
var super_taiyaki_scene = preload("res://Essentials/super_taiyaki.tscn")
var bad_taiyaki_scene = preload("res://Essentials/bad_taiyaki.tscn")
var time_left = 60
		
func _ready() -> void:
	$"Intro title".visible = true
	await get_tree().create_timer(3.0).timeout
	$"Intro title".visible = false
	$super_taiyaki.start()
	$bad_taiyaki_timer.start()
	$GameTimer.start()


func super_update_score():
	score += 3
	$Score.text = "Score: " + str(score)
	if score >= 50:
		get_tree().change_scene_to_file("res://Essentials/Win Scene/win_screen_ez.tscn")

func _on_game_timer_timeout() -> void:
	$TimeLeft.text = "Time Left: %d" % time_left
	if time_left == 0:
		get_tree().change_scene_to_file("res://Essentials/Lose Scene/lose_screen_hard.tscn")
	print(time_left)
	time_left -= 1

func lose_health():
	health -= 1
	$Health.text = "Health: " + str(health)
	print(health)
	if health == 0:
		get_tree().change_scene_to_file("res://Essentials/Lose Scene/lose_screen_hard.tscn")

func _on_bad_taiyaki_timer_timeout() -> void:
	var bad_taiyaki = bad_taiyaki_scene.instantiate()
	bad_taiyaki.speed = 400
	bad_taiyaki.position = Vector2(randf_range(-1000, 1100.0), -1150)
	add_child(bad_taiyaki)


func _on_super_taiyaki_timeout() -> void:
	var super_taiyaki = super_taiyaki_scene.instantiate()
	super_taiyaki.speed = 450
	super_taiyaki.position = Vector2(randf_range(-1000, 1100.0), -1150)
	add_child(super_taiyaki)
	


func _on_burning_lava_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_tree().change_scene_to_file("res://Essentials/Lose Scene/lose_screen_med.tscn")


func _on_lava_again_timeout() -> void:
	$"lava happening".start()
	animation.play("up")
	$"lava again".paused
	
	
	


func _on_lava_happening_timeout() -> void:
	animation.play("down")
	await get_tree().create_timer(5.0).timeout
	$"lava again".start()
