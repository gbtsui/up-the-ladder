extends CharacterBody2D
class_name BigSwordHaha

var timer = 1.0

func _process(delta):
	get_parent().look_at(get_global_mouse_position())
	
	if Input.is_action_just_pressed("mouse_left") and timer <= 0:
		get_parent().get_parent().animation_player.play("attack")
		timer = 1.0
	
	if timer > 0:
		timer -= delta
