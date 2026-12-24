extends Node2D

@onready var player = %Player
var dialStage = -1
var dialWait = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage == 27:
		dialStage = 1
		dialWait = true
		player.position = Vector2(288, 175)
		player.visible = false
		visible = true
		GameManager.InCutscene = true
		await get_tree().create_timer(4.1, false).timeout
		GameManager.SetDialog("Kahirap ngayong makahingi ng tulong kay Ate Ellia, dahil sa kanyang love life.", true, 0 , GameManager._1_player_calm, 2)
		dialWait = false
	else:
		visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if Input.is_action_just_pressed("LMB") && !dialWait && !GameManager.TextSlowShowing:
		dialStage += 1
		match(dialStage):
			2:
				GameManager.SetDialog("Hay naku ang mga bata.", true, 0 , GameManager._1_player_calm, 2)
			3:
				GameManager.SetDialog("(Mas matanda pa siya sa akin)", true, 0 , GameManager._1_player_calm, 2)
			4:
				GameManager.SetDialog("sana tulungan ako nung kanyang lalaki para maipon nya ang payo ko.", true, 0 , GameManager._1_player_calm, 2)
			5:
				$AnimationPlayer.play("Player_2")
				GameManager.SetDialog()
				GameManager.PlayBlackAnim(0, 0.1)
				await get_tree().create_timer(1.8, false).timeout
				GameManager.close_open.play()
				await get_tree().create_timer(.2, false).timeout
				GameManager.StoryStage = 1
				GameManager.rice_cut_rank = -1
				GameManager.ChangeSceneNormal("res://Scenes/ending_credits.tscn")
	pass
