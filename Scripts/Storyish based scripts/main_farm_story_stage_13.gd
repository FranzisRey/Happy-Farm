extends Node2D

@onready var player = %Player
@onready var sister = $Sister
var dialStage = -1

# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage == 13:
		visible = true
		sister.arm.play("Left")
		sister.body.play("Left")
		sister.hat.play("Left")
		visible = true
		player.position = Vector2(288, 175)
		player.visible = false
		GameManager.InCutscene = true
		await get_tree().create_timer(.5, 0).timeout
		$AnimationPlayer.play("anim1")
		await get_tree().create_timer(2.5, 0).timeout
		dialStage = 1
		GameManager.SetDialog("Ito ate, halaman ng saging.", 1, 1, GameManager._1_player_calm, 2)
	else:
		sister.process_mode = Node.PROCESS_MODE_DISABLED
		visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("LMB") && !GameManager.TextSlowShowing && dialStage != -1:
		dialStage += 1
		match(dialStage):
			2:
				GameManager.SetDialog("Baka Water Sucker yan nakuma mo, kung yun nga ay nabudol ka na.", 1, 1, GameManager._1_sister_calm, 2)
			3:
				GameManager.SetDialog("Huwag kang mag-alala Ate Ellia, Sword Sucker itong natabas ko sa kanila.", 1, 1, GameManager._2_player_confused, 2)
			4:
				GameManager.SetDialog("Very good! Mas maraming saging ang makukuha natin diyan.", 1, 1, GameManager._1_sister_calm, 2)
			5:
				GameManager.SetDialog("Sabi daw?", 1, 1, GameManager._7_player_smug, 2)
			6:
				GameManager.SetDialog("Basta itanim mo yan bago ikaw ang iburol ko sa lupa.", 1, 1, GameManager._3_sister_angry, 2)
			7:
				GameManager.StoryStage = 14
				dialStage = -1
				GameManager.SetDialog()
				GameManager.ChangeSceneNormal("res://Scenes/banana_plant.tscn")
				
	pass
