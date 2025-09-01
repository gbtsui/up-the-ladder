extends CharacterBody2D

@onready var player = get_parent().get_node("Player")

func _process(delta: float) -> void:
	global_position.y = player.global_position.y
