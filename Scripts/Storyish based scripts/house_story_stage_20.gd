extends Node2D

@onready var player = $"../Player"
@onready var no_leaving = $"No leaving"

var tryingToLeave = false

@onready var sleep_button = $"Sleep Button"

var dialStage = -1

var inDial = false

var dialWait = false

# Called when the node enters the scene tree for the first time.
func _ready():
	if GameManager.StoryStage == 20:
		GameManager.noMusic = true
		visible = true
		player.position = Vector2(179, -159)
	else:
		visible = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	"Ilang buwan ang pumasa"
	if GameManager.StoryStage == 20:
		
		visible = true
		if inDial && Input.is_action_just_pressed("LMB") && !dialWait && !GameManager.TextSlowShowing:
			dialStage += 1
			match (dialStage):
				2:
					GameManager.SetDialog("Puputulin ko rin maliban sa sanga para tumubo ulit ang saging.", true, 0, GameManager._1_player_calm_nohat, 3)
				3:
					GameManager.SetDialog()
					await get_tree().create_timer(.1, false).timeout
					$CanvasLayer/Control/TextAnim.play("TextAnim")
					await get_tree().create_timer(4.5, false).timeout
					GameManager.InCutscene = false
					GameManager.StoryStage = 21
					GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn", true, false)
					
		
		if $Area2D.has_overlapping_bodies() && player.bodySprite.animation == "Down":
			sleep_button.disabled = false
			sleep_button.visible = true
		else:
			sleep_button.disabled = true
			sleep_button.visible = false
			
		if GameManager.InCutscene == true:
			sleep_button.disabled = true
			
		if tryingToLeave && Input.is_action_just_pressed("LMB") && !GameManager.TextSlowShowing:
			tryingToLeave = false
			GameManager.InCutscene = false
			GameManager.SetDialog()
	
		if no_leaving.has_overlapping_bodies() && !GameManager.InCutscene:
			GameManager.InCutscene = true
			GameManager.SetDialog("Inaantok na ako.", true, 0, GameManager._2_player_confused_nohat, 4)
			tryingToLeave = true
			player.position.y = -90
	else:
		visible = false
		sleep_button.disabled = true
	pass


func _on_sleep_button_button_down():
	dialWait = true
	GameManager.InCutscene = true
	GameManager.PlayBlackAnim(0)
	await get_tree().create_timer(1, false).timeout
	inDial = true
	dialStage = 1
	dialWait = false
	GameManager.SetDialog("Ilang buwan na, yung tinanim ko ay naging puno na namumunga. Ngayong araw na ito pwede ko nang mapitas ang hinog na saging na aking tinanim.", 1, 0, GameManager._1_player_calm_nohat, 2)
	pass # Replace with function body.
