extends Control

func _ready():
	visible = false

func pause():
	visible = true
	await get_tree().create_timer(2).timeout
	get_tree().quit()
