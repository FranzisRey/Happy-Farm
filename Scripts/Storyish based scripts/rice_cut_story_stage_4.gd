extends Node2D

@onready var tutorial = $"../CanvasLayer/Tutorial"
@onready var video_stream_player = $"../CanvasLayer/Tutorial/AspectRatioContainer/VideoStreamPlayer"

var diaStage = -1
# Called when the node enters the scene tree for the first time.
func _ready():
	tutorial.visible = false
	if GameManager.StoryStage == 4:
		await get_tree().create_timer(.25, false).timeout
		video_stream_player.play()
		await get_tree().create_timer(.75, false).timeout
		diaStage = 1
		GameManager.InCutscene = true
		tutorial.visible = true
		
		GameManager.SetDialog("Wag mong masyadong itaas ang pag-aani ha.", true, 1, GameManager._1_sister_calm, 2) # sis 1
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if diaStage != -1:
		if Input.is_action_just_pressed("LMB") && !GameManager.TextSlowShowing:
			diaStage += 1
			match diaStage:
				2:
					GameManager.SetDialog("Oo, alam ko pa naman kung anong gagawin ko dine.", true, 1, GameManager._7_player_smug, 2) # player 7
				3:
					GameManager.SetDialog("Tinutulungan na nga at lahat >:(", true, 1, GameManager._3_sister_angry, 2) # sis 3
				4:
					tutorial.visible = false
					video_stream_player.stop()
					GameManager.InCutscene = false
					diaStage = -1
					GameManager.SetDialog()
					pass
			
	pass
