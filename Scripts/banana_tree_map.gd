extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage >= 15:
		$StaticBody2D.process_mode = Node.PROCESS_MODE_INHERIT
		visible = true
	else:
		$StaticBody2D.process_mode = Node.PROCESS_MODE_DISABLED
		
		visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.StoryStage >= 15:
		$StaticBody2D.process_mode = Node.PROCESS_MODE_INHERIT
		visible = true
	else:
		
		$StaticBody2D.process_mode = Node.PROCESS_MODE_DISABLED
		visible = false
	pass
