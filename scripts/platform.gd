extends Node2D
class_name Platform

@export var xp_spawn_chance: float = 0.4

@onready var xp_pool: Array[PackedScene] = [
	preload("res://scenes/upgrades/jump_upgrade.tscn"),
	preload("res://scenes/upgrades/speed_upgrade.tscn")
]

func spawn_xp():
	var chance = randf()
	if chance > xp_spawn_chance:
		var instance = xp_pool[randi_range(0,1)].instantiate()
		instance.global_position = Vector2(global_position.x, global_position.y - 100)
		get_tree().root.get_node("World").add_child(instance)
# -100 y :3
