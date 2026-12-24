extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("To_clear")
	await get_tree().create_timer(4, false).timeout
	$AnimationPlayer.play("To_black")
	await get_tree().create_timer(4, false).timeout
	GameManager.StoryStage = 24
	GameManager.saved_player_pos = Vector2(448, 144)
	GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	pass
