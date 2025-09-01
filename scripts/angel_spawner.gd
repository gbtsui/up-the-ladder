extends Node
class_name AngelSpawner

# man i'm not pooling i'm too lazy it's due in like 2 hours anyways
@onready var angel_scene = preload("res://scenes/entities/fallen_angel.tscn")
@onready var player = get_parent().get_node("Player")
@onready var world = get_parent()

var next_y = -10000

func spawn_angel():
	var angel = angel_scene.instantiate()
	angel.global_position.y = next_y
	next_y -= randi_range(1000, 5000)
	add_child(angel)

func _process(delta):
	var player_position = player.global_position
	if next_y > player_position.y - 1000:
		spawn_angel()
