extends Node2D

var save_path = "user://savegame.tres"
func Save():
	var savedGame:SavedGame = SavedGame.new()
	if has_node("/root/Main Farm/Player") && get_tree().current_scene.name == "Main Farm":
		savedGame.player_pos = $"/root/Main Farm/Player".position
	else:
		if FileAccess.file_exists(save_path):
			var savedgame2:SavedGame = load(save_path)
			if get_tree().current_scene.name == "Main Farm":
				savedGame.player_pos = savedgame2.player_pos
			else:
				savedGame.player_pos = Vector2.INF
		else:
			savedGame.player_pos = Vector2.INF
		
	savedGame.storyStage = GameManager.StoryStage
	savedGame.rice_cut_rank = GameManager.rice_cut_rank
	
	savedGame.music_vol = GameManager.music_vol
	savedGame.sfx_vol = GameManager.sfx_vol
	
	ResourceSaver.save(savedGame, save_path)
	
func Load():
	if FileAccess.file_exists(save_path):
		
		var savedgame:SavedGame = load(save_path)
		
		GameManager.saved_player_pos = savedgame.player_pos
		GameManager.StoryStage = savedgame.storyStage
		GameManager.rice_cut_rank = savedgame.rice_cut_rank
		
		GameManager.music_vol = savedgame.music_vol
		GameManager.sfx_vol = savedgame.sfx_vol
		
	pass

func _notification(what):
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		Save()
		get_tree().quit() # default behavior
