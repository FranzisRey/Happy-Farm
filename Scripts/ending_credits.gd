extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$Ending.position.y -= .5
	pass


func _on_timer_timeout():
	GameManager.ChangeSceneNormal("res://Scenes/Start_menu.tscn")
	pass # Replace with function body.
