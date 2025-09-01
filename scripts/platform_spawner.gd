extends Node
class_name PlatformSpawner

@export var platform_pool: PlatformPool
@export var min_gap = 200
@export var max_gap = 250
@export var min_x = -1100
@export var max_x = 1100
@export var min_per_y = 3
@export var max_per_y = 5

var next_y = 0

func _ready():
	for i in range(10):
		spawn_platforms()

func spawn_platforms():
	print("spawning platforms!", next_y, " ", get_parent().get_node("Player").global_position.y)
	var platform_number = randi_range(min_per_y, max_per_y)
	for i in range(platform_number):
		var platform = platform_pool.get_platform()
		if platform:
			var x = randf_range(min_x, max_x)
			#next_y -= (randi_range(min_gap, max_gap) / platform_number) * 2
			platform.global_position = Vector2(x, next_y)
			platform.spawn_xp()
	next_y -= randi_range(min_gap, max_gap)

func _process(delta):
	var player_position = get_parent().get_node("Player").global_position
	if next_y > player_position.y - 3000:
		spawn_platforms()
	
	for platform in platform_pool.pool:
		if platform.visible and (platform.global_position.y > get_parent().get_node("Player").global_position.y + 2000):
			platform.visible = false
			print("despawning platform ", platform)
