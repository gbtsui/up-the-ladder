extends Node
class_name GravityManager

@onready var parent: CharacterBody2D = get_parent()
const GRAVITY = 981.0

func _physics_process(delta: float) -> void:
	#if parent.is_on_floor() and parent.velocity.y < 0: # moderately janky code that will work for now
	#	parent.velocity.y = 0
	#	parent.jumps_left = parent.max_jumps
	#else:
	parent.velocity.y += GRAVITY * delta
	

	#parent.move_and_collide(parent.velocity)
