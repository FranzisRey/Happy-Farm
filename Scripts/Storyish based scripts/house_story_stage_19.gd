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

var StoryStage19MainCutscene = false
var dialogue = -1
var dialWait = true
# Called when the node enters the scene tree for the first time.
func _ready():
	$Sister/CollisionShape2D.disabled = true
	$Dad/CollisionShape2D.disabled = true
	if GameManager.StoryStage != 19:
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
	if GameManager.StoryStage == 19:
		no_leaving.monitoring = true
		player_is_close.monitoring = true
		
		dad.body.play("Up")
		dad.arm.play("Up")
		dad.hat.play("Up")
		
		
		if player_is_close.has_overlapping_bodies() && !GameManager.InCutscene:
			sit_down.visible = true
			sit_down.disabled = 0
		else:
			sit_down.visible = false
			sit_down.disabled = 1
			
		if StoryStage19MainCutscene && -1 != dialogue:
			if Input.is_action_just_pressed("LMB") && !sit_down.is_hovered() && !GameManager.TextSlowShowing && dialWait:
				dialogue += 1
				match dialogue:
					2:
						GameManager.SetDialog("Opo naman, pero naisip ka na rin po, bakit hindi po kayo nagtanim ng puno ng saging matagal na po?", true, 1, GameManager._2_player_confused_nohat, 2)
					3:
						$"../DinnerScene".play()
						GameManager.SetDialog("Matagal kong naisipan iyan, gusto ko talaga, kaso nga lang baka walang mag-intindi. Marami na akong halamang pinabayaan, siguro yung halaman dun sa lamesa ang matitira kung wala ang ate mo.", true, 1, GameManager._5_dad_sad_nohat, 3)
					4:
						GameManager.SetDialog("Nakakahiya rin sa mga kapit-bahay natin at tinulungan ako kahit walang mabayaran, mas lalo na at meron rin silang mga inaalagaan. Kung nandito pa ang ina ninyo, siguro hindi kasing-bigat and sitwasyon natin ngayon.", true, 1, GameManager._5_dad_sad_nohat, 3)
					5:
						GameManager.SetDialog("Pasensya na lang 'tay, kung di pa ako kumuha ng trabaho, siguro malaki ang maitutulong ko sa inyo.", true, 1, GameManager._5_player_sad_nohat, 2)
					6:
						GameManager.SetDialog("Wag ka namang mabigat sa sarili mo, mabuti nga at meron sa pamilya na nagtatrabaho gaya mo, sayang naman rin yun na scholarship mo kung dito ka rin nagpapakahirap.", true, 1, GameManager._2_dad_confused_nohat, 3)
					7:
						sister.arm.play("Left")
						sister.hat.play("Left")
						sister.body.play("Left")
						GameManager.SetDialog("Oo. Matagal na’ng lumipas noong huli kang nandito, pero marami ka namang natulongan sa amin, Kahit hindi naman tulong sa palay mismo.", true, 1, GameManager._2_sister_confused_nohat, 2)
					8:
						player.armSprite.play("Right")
						player.hatSprite.play("Right")
						player.bodySprite.play("Right")
						GameManager.SetDialog("Salamat ate. Ay sya, kumain nalang tayo bago lumamig ang luto.", true, 1, GameManager._2_player_confused_nohat, 2)
					9:
						player.armSprite.play("Down")
						player.hatSprite.play("Down")
						player.bodySprite.play("Down")
						GameManager.SetDialog()
						GameManager.SetDialog()
						dialWait = false
						GameManager.PlayBlackAnim(0)
						await get_tree().create_timer(.1, false).timeout
						visible = false
						
						$Camera2D.enabled = false
						player.enabledLol = true
						player.position = Vector2(179.0 ,-170.0)
						
						
						await get_tree().create_timer(1.9, false).timeout
						visible = false
						GameManager.PlayBlackAnim(1)
						no_leaving.monitoring = false
						player_is_close.monitoring = false
						await get_tree().create_timer(.2, false).timeout
						$"../Table and Chair/TableCol".process_mode = Node.PROCESS_MODE_INHERIT
						GameManager.SetDialog("Inaantok na ako. . . .", true, 0, GameManager._2_player_confused_nohat, 4)
						dialWait = true
					10:
						GameManager.InCutscene = false
						GameManager.SetDialog()
						GameManager.StoryStage = 20
						StoryStage19MainCutscene = 0
						dialogue = -1
						pass
						
						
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
	
	GameManager.noMusic = true
	
	StoryStage19MainCutscene = true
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
	dialogue = 7
	GameManager.SetDialog("O, ayos ba yun tanim mo ng saging?", true, 1, GameManager._2_dad_confused_nohat, 3)
	pass # Replace with function body.
