extends Node2D

var windowToCameraRatio
var windowSize

var ifBig = true
var StoryStage = -1
var rice_cut_rank = -1

@onready var label = $CanvasLayer/DialogBox/Label
@onready var dialog_box = $CanvasLayer/DialogBox
@onready var saved_player_pos:Vector2 = Vector2.INF
@onready var icon = $CanvasLayer/DialogBox/Icon
@onready var icon_bg = $"CanvasLayer/DialogBox/Icon BG"
var InCutscene:bool = false
var TextSlowShowing = false
var TextShowingTime = 0
var TextShowSpeed = 1
signal TextIsFinsihed
var ifFadedIn = true
var MinTimeLoadStart: bool = false
var isPaused = false
signal GotPaused
signal GotUnpaused
var InTransition = false

var music_bus := AudioServer.get_bus_index("Music")
var sfx_bus := AudioServer.get_bus_index("SFX")

var music_vol = 1.0
var sfx_vol = 1.0


var scene_loading
var scene_path
# Game is 320x180 
#player faces
const _1_player_calm_nohat = "res://Sprites/Player png faces/1Player_Calm(nohat).png"
const _1_player_calm = "res://Sprites/Player png faces/1Player_Calm.png"
const _2_player_confused_nohat = "res://Sprites/Player png faces/2Player_Confused(nohat).png"
const _2_player_confused = "res://Sprites/Player png faces/2Player_Confused.png"
const _3_player_angry_nohat = "res://Sprites/Player png faces/3Player_Angry(nohat).png"
const _3_player_angry = "res://Sprites/Player png faces/3Player_Angry.png"
const _4_player_annoyed_nohat = "res://Sprites/Player png faces/4Player_Annoyed(nohat).png"
const _4_player_annoyed = "res://Sprites/Player png faces/4Player_Annoyed.png"
const _5_player_sad_nohat = "res://Sprites/Player png faces/5Player_Sad(nohat).png"
const _5_player_sad = "res://Sprites/Player png faces/5Player_Sad.png"
const _6_player_joyful_nohat = "res://Sprites/Player png faces/6Player_Joyfu(nohat)l.png"
const _6_player_joyful = "res://Sprites/Player png faces/6Player_Joyful.png"
const _7_player_smug_nohat = "res://Sprites/Player png faces/7Player_Smug(nohat).png"
const _7_player_smug = "res://Sprites/Player png faces/7Player_Smug.png"
const _8_player_stupidface_nohat = "res://Sprites/Player png faces/8Player_stupidface(nohat).png"
const _8_player_stupidface = "res://Sprites/Player png faces/8Player_stupidface.png"
#sister faces
const _1_sister_calm_nohat = "res://Sprites/Sister png faces/1SisterEllia_Calm(nohat).png"
const _1_sister_calm = "res://Sprites/Sister png faces/1SisterEllia_Calm.png"
const _2_sister_confused_nohat = "res://Sprites/Sister png faces/2SisterEllia_Confused(nohat).png"
const _2_sister_confused = "res://Sprites/Sister png faces/2SisterEllia_Confused.png"
const _3_sister_angry_nohat = "res://Sprites/Sister png faces/3SisterEllia_Angry(nohat).png"
const _3_sister_angry = "res://Sprites/Sister png faces/3SisterEllia_Angry.png"
const _4_sister_annoyed_nohat = "res://Sprites/Sister png faces/4SisterEllia_Annoyed(nohat).png"
const _4_sister_annoyed = "res://Sprites/Sister png faces/4SisterEllia_Annoyed.png"
const _5_sister_sad_nohat = "res://Sprites/Sister png faces/5SisterEllia_Sad(nohat).png"
const _5_sister_sad = "res://Sprites/Sister png faces/5SisterEllia_Sad.png"
const _6_sister_joyful_nohat = "res://Sprites/Sister png faces/6SisterEllia_Joyful(nohat).png"
const _6_sister_joyful = "res://Sprites/Sister png faces/6SisterEllia_Joyful.png"
const _7_sister_smug_nohat = "res://Sprites/Sister png faces/7SisterEllia_Smug(nohat).png"
const _7_sister_smug = "res://Sprites/Sister png faces/7SisterEllia_Smug.png"
# dad faces
const _1_dad_calm_nohat = "res://Sprites/Father png faces/1Father_Calm(nohat).png"
const _1_dad_calm = "res://Sprites/Father png faces/1Father_Calm.png"
const _2_dad_confused_nohat = "res://Sprites/Father png faces/2Father_Confused(nohat).png"
const _2_dad_confused = "res://Sprites/Father png faces/2Father_Confused.png"
const _3_dad_angry_nohat = "res://Sprites/Father png faces/3Father_Angry(nohat).png"
const _3_dad_angry = "res://Sprites/Father png faces/3Father_Angry.png"
const _5_dad_sad_nohat = "res://Sprites/Father png faces/5Father_Sad(nohat).png"
const _5_dad_sad = "res://Sprites/Father png faces/5Father_Sad.png"
const _6_dad_joyful_nohat = "res://Sprites/Father png faces/6Father_Joyful(nohat).png"
const _6_dad_joyful = "res://Sprites/Father png faces/6Father_Joyful.png"

var characterVoice = -1


@onready var player_voice = $PlayerVoice
@onready var sister_voice = $SisterVoice
@onready var dad_voice = $DadVoice

@onready var roaming_outdoor_music = $RoamingOutdoorMusic
@onready var indoor_music = $IndoorMusic
@onready var rice_minigame_music = $RiceMinigameMusic
@onready var main_menu_theme = $MainMenuTheme

@onready var close_open = $CloseOpen

@onready var pause_menu = $"CanvasLayer/Pause Menu"

var _currentScene
var _get_tree

var noMusic = false

@onready var click = $Click
@onready var click_2 = $Click2

@onready var volume_sliders = $"CanvasLayer/Pause Menu/Volume Sliders"
@onready var music_slider = $"CanvasLayer/Pause Menu/Volume Sliders/Music_Slider"
@onready var sfx_slider = $"CanvasLayer/Pause Menu/Volume Sliders/SFX_Slider"
# Called when the node enters the scene tree for the first time.
func _ready():
	
	pause_menu.visible = false
	Input.set_custom_mouse_cursor(load("res://Sprites/Suckle.png"), Input.CURSOR_CROSS)
	saved_player_pos = Vector2.INF
	$SaveLoadManager.Load()
	music_slider.value = music_vol
	sfx_slider.value = sfx_vol
	get_window().content_scale_size = Vector2i(320, 180)
	pause_menu.connect("_continue_signal", ContinuePauseThing)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	music_slider.editable = volume_sliders.visible
	sfx_slider.editable = volume_sliders.visible
	
	music_vol = music_slider.value
	sfx_vol = sfx_slider.value
	
	AudioServer.set_bus_volume_linear(music_bus, music_vol)
	AudioServer.set_bus_volume_linear(sfx_bus, sfx_vol)
	_get_tree = get_tree()
	_currentScene = _get_tree.current_scene
	if noMusic:
		StopAllMusic()
	
	# Pausing
	if Input.is_action_just_pressed("ESC") && !isPaused && !_get_tree.get_first_node_in_group("Cant Pause"):
		volume_sliders.visible = false
		music_slider.value = music_vol
		sfx_slider.value = sfx_vol
		GotPaused.emit()
		pause_menu.visible = true
		print("pause")
		isPaused = true
		_get_tree.paused = true
	elif Input.is_action_just_pressed("ESC") && isPaused:
		
		GotUnpaused.emit()
		pause_menu.visible = false
		print("nah")
		isPaused = false
		_get_tree.paused = false
			
	if _get_tree.get_first_node_in_group("Cant Pause"):
		volume_sliders.visible = true
		GotUnpaused.emit()
		pause_menu.visible = false
		print("nah")
		isPaused = false
		_get_tree.paused = false

		



	if _currentScene != null:
		if _currentScene.name == "Main Farm" && !roaming_outdoor_music.playing && !noMusic && !InTransition:
			roaming_outdoor_music.play()
		elif _currentScene.name == "House" && !indoor_music.playing && !noMusic && !InTransition:
			indoor_music.play()
		elif _get_tree.get_first_node_in_group("MiniGames") && !rice_minigame_music.playing && !noMusic && !InTransition:
			rice_minigame_music.play()
		elif (_currentScene.name == "Start Menu" || _currentScene.name == "Ending Credits") && !main_menu_theme.playing && !noMusic && !InTransition:
			main_menu_theme.play()
	
	
	
	
	
	
	if Input.is_action_just_pressed("F11") && get_window().mode == Window.MODE_FULLSCREEN:
		get_window().mode = Window.MODE_WINDOWED
	elif Input.is_action_just_pressed("F11"):
		get_window().mode = Window.MODE_FULLSCREEN
	if TextSlowShowing && InCutscene && !_get_tree.paused:
		if $WhenComma.is_stopped() && $WhenDot.is_stopped():
			TextShowingTime += 1
		if TextShowingTime >= TextShowSpeed:
			if label.text[label.visible_characters-1] != " ":
				if characterVoice == 1:
					
					player_voice.play()
				elif characterVoice == 2:
					sister_voice.play()
				elif characterVoice == 3:
					dad_voice.play()
			label.visible_characters += 1
			TextShowingTime = 0
			if label.text[label.visible_characters-1] == ",":
				$WhenComma.start()
			elif label.text.substr(label.visible_characters-1, 2) == ". ":
				$WhenDot.start()
		if label.visible_ratio >= 1:
			TextIsFinsihed.emit()
			characterVoice = -1
			TextSlowShowing = false
			
		if TextShowSpeed == -1:
			label.visible_ratio = 1
			TextSlowShowing = false
	
	if scene_loading:
		var progress = []
		var status = ResourceLoader.load_threaded_get_status(scene_path, progress)
		if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED && $MinTimeLoad.is_stopped():
			var packed_scene = ResourceLoader.load_threaded_get(scene_path)
			InTransition = false
			_get_tree.change_scene_to_packed(packed_scene)
			if ifFadedIn:
				PlayBlackAnim(1)
			elif !ifFadedIn:
				ifFadedIn = false
			scene_path = ""
			scene_loading = false
			MinTimeLoadStart = false
			
	pass
	
	
	
	
	
	
	
func PlayBlackAnim(id:int, speed:float = 1.0):
	$CanvasLayer/BlackAnim.speed_scale = speed
	if id == 0:
		$CanvasLayer/BlackAnim.play("To_black")
	else:
		$CanvasLayer/BlackAnim.play("From_black")
		
# this is for doors and the minigames
func ChangeToPlace(id:int, index:int):
	if !close_open.playing:
		close_open.play()
	StopAllMusic()
	InTransition = true
	if !MinTimeLoadStart:
		$MinTimeLoad.start()
		MinTimeLoadStart = true
	if id == 1:
		if index:
			saved_player_pos = Vector2(288, 175)
			scene_path = "res://Scenes/main_farm.tscn"
			ResourceLoader.load_threaded_request(scene_path)
			scene_loading = true
			PlayBlackAnim(0)
		else:
			scene_path = "res://Scenes/house.tscn"
			ResourceLoader.load_threaded_request(scene_path)
			scene_loading = true
			PlayBlackAnim(0)
			pass
			
func ChangeSceneNormal(path:String, ifFadeIn:bool = true, IfFadeReal:bool = true):
	StopAllMusic()
	ifFadedIn = ifFadeIn
	IfFadeReal
	InTransition = true
	if !MinTimeLoadStart:
		$MinTimeLoad.start()
		MinTimeLoadStart = true
	scene_path = path
	ResourceLoader.load_threaded_request(scene_path)
	scene_loading = true
	if IfFadeReal:
		PlayBlackAnim(0)

# x is where the dialog is, y is where the dialog is
#type = 0 is no icon, type = 1 has icon
func SetDialog(text:String = "", ifVisible:bool = false, type:int = 0, pfp:String = "", spd:int = -1):
	
	if pfp.contains("Player"):
		characterVoice = 1
	elif pfp.contains("Sister"):
		characterVoice = 2
	elif pfp.contains("Father"):
		characterVoice = 3
	else:
		characterVoice = -1
	if !TextSlowShowing:
		label.visible_characters = 0
	if ifVisible:
		TextSlowShowing = true
	TextShowSpeed = spd
	label.offset_left = type*48+8
	label.text = text
	icon.visible = type
	icon_bg.visible = type
	$CanvasLayer/DialogBox/Polygon2D2.visible = type
	$CanvasLayer/DialogBox/Polygon2D.visible = type
	icon.texture = load(pfp)
	dialog_box.visible = ifVisible
	return false
	
func StopAllMusic():
	roaming_outdoor_music.stop()
	indoor_music.stop()
	rice_minigame_music.stop()
	main_menu_theme.stop()
	
func ResetScene():
	PlayBlackAnim(0)
	await _get_tree.create_timer(.20, false).timeout
	_get_tree.reload_current_scene()
	PlayBlackAnim(1)

func ContinuePauseThing():
	if isPaused:
		volume_sliders.visible = false
		GotUnpaused.emit()
		pause_menu.visible = false
		print("nah")
		isPaused = false
		_get_tree.paused = false

func SilderChange():
	if isPaused:
		click_2.play()
		pass


func _on_music_slider_value_changed(value):
	SilderChange()
	pass # Replace with function body.


func _on_sfx_slider_value_changed(value):
	SilderChange()
	pass # Replace with function body.
