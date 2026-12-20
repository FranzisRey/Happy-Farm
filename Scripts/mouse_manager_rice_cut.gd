extends Node2D

var TrailPoints = []
var ifMouseIsDown = false
var CutPoints = [Vector2(NAN,NAN),Vector2(NAN,NAN)]
var cutAction = false
var mouseHeld = false
var gotPaused = false

var unpauseRehold = false

signal finished
@onready var rice_cut_scene = $".."

@onready var cut_timer = $"../CutTimer"
@onready var suckle = $Suckle
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

@onready var swing_1 = $"../Swing1"
@onready var swing_2 = $"../Swing2"
@onready var swing_3 = $"../Swing3"
@onready var swing_4 = $"../Swing4"
@onready var swingSfx = [swing_1, swing_2, swing_3, swing_4]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	suckle.global_position = get_global_mouse_position() - Vector2(-4,-1)
	
	
	if get_tree().paused && !unpauseRehold:
		unpauseRehold = true
	elif !get_tree().paused && unpauseRehold && !Input.is_action_pressed("LMB"):
		unpauseRehold = false
	
	
	
	if(Input.is_action_pressed("LMB")) && rice_cut_scene.canCut && !GameManager.InCutscene && !get_tree().paused && !unpauseRehold:
		
		if(!cutAction && !mouseHeld):
			CutPoints[0] = get_global_mouse_position()
			cut_timer.start()
		cutAction = true
		
		if(cut_timer.is_stopped()):
			if cutAction && is_nan(CutPoints[1][0]):
				
				
				#print(abs(first_angle - (total_angle / 8))*(180/PI))
				CutPoints[1] = get_global_mouse_position()
				
				var cutPointsMid = CutPoints[0].lerp(CutPoints[1], .5)
				var min_dis = INF
				for i in range(10):
					min_dis = min(min_dis, $Line.points[i].distance_to(cutPointsMid))
				var randSwing = randi_range(0, 3)
				
				swingSfx[randSwing].pitch_scale = randf_range(.9, 1.1)
				swingSfx[randSwing].volume_linear = CutPoints[0].distance_to(CutPoints[1])/80
				swingSfx[randSwing].play()
				print(CutPoints[0].distance_to(CutPoints[1])/80)
				if min_dis <= 10:
					finished.emit()
				else:
					print("- please")
			cutAction = false
		mouseHeld = true
		
	else:
		CutPoints = [Vector2(NAN,NAN),Vector2(NAN,NAN)]
		cut_timer.stop()
		cutAction = false
		mouseHeld = false
		
	
	
	if(cutAction):
		$Line.default_color = Color.RED
	else:
		$Line.default_color = Color.WHITE
	
	if !get_tree().paused:
		TrailPoints.push_front(get_global_mouse_position())
	if TrailPoints.size() >= 11:
		TrailPoints.pop_back()
	if get_tree().paused && gotPaused:
		TrailPoints.fill(get_global_mouse_position())
		gotPaused = false
	$Line.points = TrailPoints
	
	if get_tree().paused:
		gotPaused = true
	pass
