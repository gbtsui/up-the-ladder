extends Node
class_name PlayerAnimationManager

@onready var parent: Player = get_parent()

var last_dir = "left"

func _process(delta):
	if parent.velocity.x > 0 and last_dir == "left":
		parent.animated_sprite.flip_h = false
		last_dir = "left"
	else:
		parent.animated_sprite.flip_h = true
	
	if parent.velocity.y > 0 and !parent.is_on_floor():
		parent.animated_sprite.play("fall_down")
	elif parent.velocity.y < 0:
		parent.animated_sprite.play("jump_up")
	
	elif abs(parent.velocity.x) > 0:
		parent.animated_sprite.play("walk")
	
	
	else:
		parent.animated_sprite.play("idle")
