extends Node
class_name BooletPool

@export var boolet_scene = preload("res://scenes/entities/boolet.tscn")

var pool: Array[Boolet] = []
var pool_size = 255

func _ready():
	for i in range(pool_size):
		var boolet = boolet_scene.instantiate()
		boolet.visible = false
		add_child(boolet)
		pool.append(boolet)

func spawn_boolet(pos: Vector2, dir: Vector2) -> Boolet:
	for boolet in pool:
		if !boolet.visible and !boolet.moving:
			boolet.fire(pos, dir)
			return boolet
	
	return null
