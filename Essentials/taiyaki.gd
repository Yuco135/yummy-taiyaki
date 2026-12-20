extends Area2D


var speed = 200
@onready var main_scene = get_parent()

func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > 875:
		queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		get_parent().normal_update_score()
	queue_free()
