extends Node2D

@onready var banana_tree_3 = $BananaTree3
@onready var banana_tree_2 = $BananaTree2
@onready var banana_sapling = $BananaSapling
@onready var static_body_2d = $StaticBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	if  GameManager.StoryStage >= 24:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = true
		banana_tree_2.visible = false
		banana_sapling.visible = false
		
	elif GameManager.StoryStage >= 21:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = false
		banana_tree_2.visible = true
		banana_sapling.visible = false
	elif GameManager.StoryStage >= 15:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = false
		banana_tree_2.visible = false
		banana_sapling.visible = true
	else:
		static_body_2d.process_mode = Node.PROCESS_MODE_DISABLED
		banana_tree_3.visible = false
		banana_tree_2.visible = false
		banana_sapling.visible = false
		
		visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if  GameManager.StoryStage >= 24:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = true
		banana_tree_2.visible = false
		banana_sapling.visible = false
	elif GameManager.StoryStage >= 21:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = false
		banana_tree_2.visible = true
		banana_sapling.visible = false
	elif GameManager.StoryStage >= 15:
		static_body_2d.process_mode = Node.PROCESS_MODE_INHERIT
		banana_tree_3.visible = false
		banana_tree_2.visible = false
		banana_sapling.visible = true
	else:
		static_body_2d.process_mode = Node.PROCESS_MODE_DISABLED
		banana_tree_3.visible = false
		banana_tree_2.visible = false
		banana_sapling.visible = false
	pass
