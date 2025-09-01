extends Area2D
class_name SpeedUpgrade

func _ready():
	$AnimatedSprite2D.play("default")


func _on_body_entered(body: Node2D) -> void:
	if (body is Player):
		body.speed_xp += 1
		body.update_values()
		queue_free()
