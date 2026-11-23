extends Control

func _on_button_button_down():
	if GameManager.StoryStage == -1:
		GameManager.StoryStage = 1
		
		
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
	pass # Replace with function body.
