extends Node2D

@onready var sister = $Sister
@onready var dad = $Dad
@onready var no_leaving = $"No leaving"
@onready var player = $"../Player"
@onready var player_is_close = $"Sit Down/PlayerIsClose"
@onready var sit_down = $"Sit Down"

@onready var p_glass = $PGlass
@onready var s_plate = $SPlate
@onready var s_glass = $SGlass
@onready var d_plate = $DPlate
@onready var d_glass = $DGlass
@onready var bowl = $Bowl

var tryingToLeave = false

var StoryStage12MainCutscene = false
var dialogue = -1
var dialWait = true
# Called when the node enters the scene tree for the first time.
func _ready():
	$Sister/CollisionShape2D.disabled = true
	$Dad/CollisionShape2D.disabled = true
	if GameManager.StoryStage != 12:
		no_leaving.monitoring = false
		player_is_close.monitoring = false
		visible = false
	else:
		visible = true
		dad.body.play("Up")
		dad.arm.play("Up")
		dad.hat.play("Up")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if GameManager.StoryStage == 12:
		no_leaving.monitoring = true
		player_is_close.monitoring = true
		
		visible = true
		dad.body.play("Up")
		dad.arm.play("Up")
		dad.hat.play("Up")
		
		
		if player_is_close.has_overlapping_bodies() && !GameManager.InCutscene:
			sit_down.visible = true
			sit_down.disabled = 0
		else:
			sit_down.visible = false
			sit_down.disabled = 1
			
		if StoryStage12MainCutscene && -1 != dialogue:
			if Input.is_action_just_pressed("LMB") && !sit_down.is_hovered() && !GameManager.TextSlowShowing && dialWait:
				dialogue += 1
				match dialogue:
					2:
						GameManager.SetDialog("Ano po yun 'tay?", true, 1, GameManager._2_player_confused_nohat, 2)
					3:
						GameManager.SetDialog("Gusto kong magkaroon tayo ng panibagong tanim na halaman.", true, 1, GameManager._1_dad_calm_nohat, 3)
					4:
						GameManager.SetDialog("Bakit naman po?", true, 1, GameManager._2_player_confused_nohat, 2)
					5:
						GameManager.SetDialog("Nalulungkot ako at kaunti na ang mga tanim natin, pati, isang hapon lang magagawa ninyo agad.", true, 1, GameManager._2_dad_confused_nohat, 3)
					6:
						GameManager.SetDialog("Ano pong halaman itong napili ninyo, ‘tay?", true, 1, GameManager._1_player_calm_nohat, 2)
					7:
						GameManager.SetDialog("Halaman ng saging tutoy. Mas masarap ang saging kapag iyong pinaghirapan talaga!", true, 1, GameManager._1_dad_calm_nohat, 3)
					8:
						GameManager.SetDialog("Ako ga po ang magtatanim.", 1, 1, GameManager._1_player_calm_nohat, 2)
					9:
						sister.arm.play("Left")
						sister.body.play("Left")
						sister.hat.play("Left")
						GameManager.SetDialog("Ay aba dapat lang, pati, di pwede na walang ginagawa sa palay.", 1, 1, GameManager._1_sister_calm_nohat, 2)
					10:
						player.armSprite.play("Right")
						player.bodySprite.play("Right")
						player.hatSprite.play("Right")
						GameManager.SetDialog("Sige na ate.", 1, 1, GameManager._1_player_calm_nohat, 2)
					11:
						player.armSprite.play("Down")
						player.bodySprite.play("Down")
						player.hatSprite.play("Down")
						GameManager.SetDialog("‘Tay, yung kapitbahay ko po, meron silang mga puno ng saging sa kanilang bakuran, baka makakahingi ako ng sanga sa kanila.", 1, 1, GameManager._1_player_calm_nohat, 2)
					12:
						GameManager.SetDialog("Pwede, wala nang babayarin maliban sa gasul.", true, 1, GameManager._6_dad_joyful_nohat, 3)
					13:
						GameManager.SetDialog("Sige, pagkatapos ninyong kumain, magpahughog at matulog na kayo agad para matapos natin sa hapon.", true, 1, GameManager._6_dad_joyful_nohat, 3)
					14:
						dialWait = false
						GameManager.SetDialog()
						GameManager.PlayBlackAnim(0)
						await get_tree().create_timer(.1,false).timeout
						$Camera2D.enabled = false
						player.enabledLol = true
						player.position = Vector2(179.0 ,-170.0)
						
						await get_tree().create_timer(.5,false).timeout
						no_leaving.monitoring = false
						player_is_close.monitoring = false
						visible = false
						$"../Table and Chair/TableCol".process_mode = Node.PROCESS_MODE_INHERIT
						GameManager.StoryStage = 13
						GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
						StoryStage12MainCutscene = 0
						dialogue = -1
						
						
		if tryingToLeave && Input.is_action_just_pressed("LMB") && !GameManager.TextSlowShowing:
			tryingToLeave = false
			GameManager.InCutscene = false
			GameManager.SetDialog()
		
		if no_leaving.has_overlapping_bodies() && !GameManager.InCutscene:
			GameManager.InCutscene = true
			GameManager.SetDialog("Kuya, saan ka pupunta?", 1, 1, GameManager._2_sister_confused_nohat, 2)
			tryingToLeave = true
			player.position.y = -90
	
	pass


func _on_sit_down_button_down():
	GameManager.click.play()
	StoryStage12MainCutscene = true
	GameManager.InCutscene = true
	GameManager.PlayBlackAnim(0)
	await get_tree().create_timer(.15,false).timeout
	$"../Table and Chair/TableCol".process_mode = Node.PROCESS_MODE_DISABLED
	player.position = Vector2(179.0 ,-153.0)
	$Camera2D.enabled = true
	player.enabledLol = false
	player.hatSprite.play("Down")
	player.bodySprite.play("Down")
	player.armSprite.play("Down")
	await get_tree().create_timer(.5,false).timeout
	GameManager.PlayBlackAnim(1)
	await get_tree().create_timer(1,false).timeout
	dialogue = 1
	GameManager.SetDialog("Anak.", true, 1, GameManager._2_dad_confused_nohat, 3)
	pass # Replace with function body.
