extends Node2D

@onready var player = %Player
@onready var sister = $Sister
var dialStage = -1
var dialWait = 0
# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage == 15:
		visible = true
		dialStage = 1
		player.position = Vector2(448, 137.0)
		GameManager.InCutscene = true
		player.armSprite.play("Up")
		player.bodySprite.play("Up")
		player.hatSprite.play("Up")
		sister.arm.play("Left")
		sister.hat.play("Left")
		sister.body.play("Left")
		dialWait = 1
		await get_tree().create_timer(.5, false).timeout
		dialWait = 0
		GameManager.SetDialog("Ikaw rin ang pagpapakain sa manok.", true, 1, GameManager._1_sister_calm, 2)
	else:
		visible = false
		sister.process_mode = Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("LMB") && !GameManager.TextSlowShowing && !dialWait && GameManager.StoryStage == 15:
		dialStage += 1
		match(dialStage):
			2:
				GameManager.SetDialog("Ako nanaman?", true, 1, GameManager._4_player_annoyed, 2)
			3:
				GameManager.SetDialog("Dapat lang, mas lalo na yan ang kadalasang iniiwasan mong gawin noon, akala mo ba nakakakiliti ang bikbik ng manok?", true, 1, GameManager._6_sister_joyful, 2)
			4:
				GameManager.SetDialog()
				GameManager.PlayBlackAnim(0)
				await get_tree().create_timer(.50, false).timeout
				sister.process_mode = Node.PROCESS_MODE_DISABLED
				GameManager.PlayBlackAnim(1)
				visible = false
				GameManager.InCutscene = false
				GameManager.StoryStage = 16
	pass
