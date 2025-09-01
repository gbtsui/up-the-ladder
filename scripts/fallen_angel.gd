extends CharacterBody2D

@onready var player = get_tree().root.get_node("World/Player")

@export var speed = 100
@export var circle_speed = 150
@export var hp = 2

func _ready():
	$AnimationPlayer.play("default")

func _process(delta: float) -> void:
	if (player.global_position - global_position).length() > 200:
		velocity = velocity.lerp((player.global_position - global_position).normalized() * speed, 0.75)
	else:
		velocity = velocity.lerp((player.global_position - global_position).normalized() * Vector2(1, -1) * circle_speed, 0.4)
	move_and_slide()
	
	$Pupil.position = (player.global_position - global_position).normalized() * 20
	$"Generic Handgun".look_at(player.global_position)
	
	cooldown -= delta
	if cooldown <= 0:
		fire()
		cooldown = 2.5


func _on_hurtbox_body_entered(body: Node2D) -> void:
	if body is BigSwordHaha:
		hp -= 1
		modulate = Color("d90000")
		await get_tree().create_timer(0.2).timeout
		modulate = Color("ffffff")
	
	if hp <= 0:
		die()

func die():
	queue_free()

@export var cooldown = 2.5
@onready var boolet_pool: BooletPool = get_tree().root.get_node("World/BooletPool")

func fire():
	boolet_pool.spawn_boolet(position, player.global_position - global_position)
