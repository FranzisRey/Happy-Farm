extends Control

@onready var volume_sliders = $"Volume Sliders"
@onready var music_slider = $"Volume Sliders/Music_Slider"
@onready var sfx_slider = $"Volume Sliders/SFX_Slider"
@onready var click = $Click
var ifFrameIsProcessed = false

func _ready():
	
	if GameManager.StoryStage > 1:
		$Button.text = "Continue"
	else:
		$Button.text = "Start"
	volume_sliders.visible = false
	music_slider.value = GameManager.music_slider.value
	sfx_slider.value = GameManager.sfx_slider.value
	await get_tree().process_frame
	ifFrameIsProcessed = true
	
func _process(delta):
	
	GameManager.music_slider.value = music_slider.value
	GameManager.sfx_slider.value = sfx_slider.value
	
	music_slider.editable = volume_sliders.visible
	sfx_slider.editable = volume_sliders.visible

func _on_button_button_down():
	GameManager.click.play()
	
	
	
	
	
	if GameManager.StoryStage == -1:
		GameManager.StoryStage = 1
		
	$Button.button_mask = 0
	if GameManager.StoryStage == 1:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/house.tscn", false)
	elif GameManager.StoryStage == 2:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/house.tscn")
	elif GameManager.StoryStage == 3:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 4:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/rice_cut_scene.tscn")
	elif GameManager.StoryStage == 5:
		GameManager.PlayBlackAnim(0)
		GameManager.saved_player_pos = Vector2(816, 144)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 6:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 7:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/rice_wack_scene.tscn")
	elif  GameManager.StoryStage == 8:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif  GameManager.StoryStage == 9:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif  GameManager.StoryStage == 10:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/chicken_scene.tscn")
	elif  GameManager.StoryStage == 11:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/Chicken feed.tscn")
	elif  GameManager.StoryStage == 12:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 13:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 14:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/banana_plant.tscn")
	elif GameManager.StoryStage == 15:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 16:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 17:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/chicken_scene.tscn")
	elif GameManager.StoryStage == 18:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/Chicken feed.tscn")
	elif GameManager.StoryStage == 19:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 20:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/house.tscn")
	elif GameManager.StoryStage == 21:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 22:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/banana_scene.tscn")
	elif GameManager.StoryStage == 23:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/banana_cut.tscn")
	elif GameManager.StoryStage == 24:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
	elif GameManager.StoryStage == 25:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/chicken_scene.tscn")
	elif GameManager.StoryStage == 26:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/Chicken feed.tscn")
	elif GameManager.StoryStage == 27:
		GameManager.PlayBlackAnim(0)
		await get_tree().create_timer(.75).timeout
		GameManager.ChangeSceneNormal("res://Scenes/main_farm.tscn")
		
	pass # Replace with function body.

func _on_settings_button_down():
	GameManager.click.play()
	volume_sliders.visible = !volume_sliders.visible
	pass # Replace with function body.


func _on_exit_button_down():
	get_tree().quit()
	pass # Replace with function body.
func SliderClick():
	if ifFrameIsProcessed:
		GameManager.click_2.play()


func _on_music_slider_value_changed(value):
	SliderClick()
	pass # Replace with function body.


func _on_sfx_slider_value_changed(value):
	SliderClick()
	pass # Replace with function body.
