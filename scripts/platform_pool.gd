extends Node
class_name PlatformPool

@export var platform_scenes: Array[PackedScene] = [
	preload("res://scenes/platforms/brick_thing.tscn"),
	preload("res://scenes/platforms/claw_platform.tscn"),
	preload("res://scenes/platforms/flat_platform.tscn"),
	preload("res://scenes/platforms/floppy_platform.tscn"),
	preload("res://scenes/platforms/illuminati_confirmed_platform.tscn"),
	preload("res://scenes/platforms/ladder.tscn"),
	preload("res://scenes/platforms/long_flat_platform.tscn"),
	preload("res://scenes/platforms/roku_platform.tscn"),
	preload("res://scenes/platforms/silly_platform.tscn"),
	preload("res://scenes/platforms/v_platform.tscn")
]

var pool: Array[Platform] = []
var pool_size = 255

func _ready():
	for i in range(pool_size):
		var rand = randi_range(0, platform_scenes.size() - 1)
		var platform = platform_scenes[rand].instantiate()
		platform.visible = false
		add_child(platform)
		pool.append(platform)

func get_platform() -> Platform:
	for platform in pool:
		if !platform.visible:
			platform.visible = true 
			print("got platform ", platform)
			return platform
	
	return null # only if all are in use
