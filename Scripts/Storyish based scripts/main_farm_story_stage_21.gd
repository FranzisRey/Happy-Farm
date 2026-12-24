extends Node2D

@onready var check_button = $"Check Button"
# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage != 21:
		visible = false
		check_button.disabled = true
	else:
		visible = true
		check_button.visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.StoryStage == 21:
		if $Area2D.has_overlapping_bodies():
			check_button.visible = true
			check_button.disabled = false
		else:
			check_button.visible = false
			check_button.disabled = true
	pass


func _on_check_button_button_down():
	GameManager.StoryStage = 22
	GameManager.ChangeSceneNormal("res://Scenes/banana_scene.tscn")
	pass # Replace with function body.
