extends CharacterBody2D
class_name Boolet

enum MODE {
	NORMAL,
	COMICALLY_SLOW,
	SINUSOIDAL,
	WEEE_SQUIGGLY_WOOO
}

var mode: MODE
var moving: bool = false
var direction: Vector2

var speed = 200
var lifespan = 5.0

# woooo yippee woo squiggly woo

func _process(delta):
	if moving:
		velocity = speed * direction
		lifespan -= delta
		move_and_slide()
		if lifespan <= 0:
			kill()

func fire(pos: Vector2, dir: Vector2):
	visible = true
	moving = true
	global_position = pos
	direction = dir.normalized()
	lifespan = 5.0

func kill():
	visible = false
	moving = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		body.kill()
