extends Node
class_name PlayerMovementManager

@onready var player: Player = get_parent()




func get_direction() -> float:
	return Input.get_axis("ui_left", "ui_right")

func _physics_process(delta: float) -> void:
	if player.is_on_floor():
		player.jumps_left = player.max_jumps
	
	if Input.is_action_just_pressed("ui_up") and player.jumps_left > 0:
		player.velocity.y = -player.jump_speed
		player.jumps_left -= 1
	
	var lambda = func ():
		if player.is_on_floor():
			return 0.5
		else:
			return 0.1
	
	player.velocity.x = lerp(player.velocity.x, player.speed * get_direction(), lambda.call())
	

	#player.move_and_collide(player.velocity)
