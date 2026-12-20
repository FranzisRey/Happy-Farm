extends Node2D
var stage = 1
@onready var animation_player = $AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready():
	animation_player.play("Intro")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("LMB") && !animation_player.is_playing():
		if stage == 1:
			stage = 2
			animation_player.play("Step 2")
		elif stage == 2:
			GameManager.StoryStage = 15
			GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	pass
