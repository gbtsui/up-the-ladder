extends Node2D

var max_height = 0

func _process(delta):
	if Input.is_action_just_pressed("escape"):
		$CanvasLayer/PauseMenu.pause()
		get_tree().paused = true
	if $Player.global_position.y < max_height:
		max_height = round($Player.global_position.y)
