extends CharacterBody2D
class_name Player

@export var jumps_left: = 1
@export var max_jumps: = 1

@onready var animation_player = $AnimationPlayer
@onready var animated_sprite = $AnimatedSprite2D
@onready var big_sword_haha = $"big sword haha"

@export var speed: float = 200.0
@export var jump_speed: float = 700.0

@export var jump_xp = 1
@export var speed_xp = 1

var dead = false

func _physics_process(delta: float) -> void:
	#move_and_collide(velocity * delta)
	move_and_slide()
	#$DebugLabel.text = str(jumps_left)
	
	$CanvasLayer/UI/JumpsLeft/Label.text = str(jumps_left)

func update_values():
	max_jumps = floor(sqrt(jump_xp))
	speed = 200.0 * (1.2 ** floor(sqrt(speed_xp)))
	
	$CanvasLayer/UI/SpeedProgress.min_value = floor(sqrt(speed_xp)) ** 2
	$CanvasLayer/UI/SpeedProgress.max_value = ceil(sqrt(speed_xp)) ** 2
	$CanvasLayer/UI/SpeedProgress.value = speed_xp
	$CanvasLayer/UI/SpeedProgress/Label.text = str(floor(sqrt(speed_xp)))

func kill():
	if (!dead):
		dead = true
		$PlayerMovementManager.queue_free()
		$CanvasLayer/DeathScreen.visible = true
		$CanvasLayer/UI.visible = false
		$CanvasLayer/DeathScreen/Label.text = str(round(-get_parent().max_height / 100))


func _on_home_button_pressed() -> void:
	get_tree().quit()
