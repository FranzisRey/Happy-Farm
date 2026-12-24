extends Node2D

var banana
var windForce:Vector2
var windDir
var canCut = true
@onready var banana_left_pin = $Node2D/BananaLeftPin
@onready var banana_right_pin = $Node2D/BananaRightPin

var bananaGot = 0
var GotNeeded = 3
var banana_gone = 0
var banana_loops = 3
var current_loop = 1
var max_gone = (banana_loops*2)-GotNeeded+1

# Called when the node enters the scene tree for the first time.
func _ready():
	var rightWindImg = $FromRightWind.texture.get_image()
	rightWindImg.flip_x()
	$FromRightWind.texture = ImageTexture.create_from_image(rightWindImg)
	banana = preload("res://Scenes/banana.tscn")
	
	var bananaIn1 = banana.instantiate()
	
	banana_left_pin.add_child(bananaIn1)
	banana_left_pin.node_b = bananaIn1.get_path()
	
	var bananaIn2 = banana.instantiate()
	
	
	
	banana_right_pin.add_child(bananaIn2)
	banana_right_pin.node_b = bananaIn2.get_path()
	
	bananaIn2.get_node(bananaIn2.get_path()).banana_reduced.flip_v = true
	bananaIn2.get_node(bananaIn2.get_path()).banana_reduced.rotation = -PI/2
	
	windDir = randi_range(-1, 1)
	windForce = Vector2(randf_range(200,300)*windDir, 0)
	SetWind()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if bananaGot >= GotNeeded && banana_gone < max_gone:
		$"Done Button".visible = true
		$"Done Button".disabled = false
	else:
		$"Done Button".visible = false
		$"Done Button".disabled = true
	
	
	#wind
	var theBananas = get_tree().get_nodes_in_group("Banana")
	#print(windForce)
	for i in theBananas:
		i.apply_force(windForce, Vector2(0,17))
		
	for i in $Basket/Area2D.get_overlapping_bodies():
		if i.is_in_group("Banana"):
			bananaGot += 1
			i.queue_free()
	if !get_tree().has_group("Banana"):
		BananaAnim()
	pass


func _on_wind_timeout():
	var lastWindDir = windDir
	while(windDir == lastWindDir):
		windDir = randi_range(-1, 1)
		#print(windDir)
	windForce = Vector2(randf_range(200,400)*windDir, 0)
	SetWind()
	pass # Replace with function body.

func SetWind():
	if windDir == 1:
		$FromLeftWind.emitting = true
		$FromRightWind.emitting = false
	elif windDir == -1:
		$FromLeftWind.emitting = false
		$FromRightWind.emitting = true
	else:
		$FromRightWind.emitting = false
		$FromLeftWind.emitting = false

func _on_mouse_manager_finished():
	var sideCheck = 10
	var minV = $"Mouse Manager".CutPoints[0].min($"Mouse Manager".CutPoints[1])
	var maxV = $"Mouse Manager".CutPoints[0].max($"Mouse Manager".CutPoints[1])
	var centerThing = (minV+maxV)/2
	print(minV.distance_to(maxV))
	if minV.distance_to(maxV) >= 5:
		print("dsfs")
		if minV.x <= (banana_left_pin.global_position.x-sideCheck) && (banana_left_pin.global_position.x+sideCheck) <= maxV.x:
			
			banana_left_pin.node_b = NodePath("")
		if minV.x <= (banana_right_pin.global_position.x-sideCheck) && (banana_right_pin.global_position.x+sideCheck) <= maxV.x:
			banana_right_pin.node_b = NodePath("")
	pass # Replace with function body.
	
func BananaAnim():
	$"Banana Anim".play("Banana Swap")
	await get_tree().create_timer(.1, false).timeout
	if get_tree() != null:
		if !get_tree().has_group("Banana"):
			current_loop += 1
			if current_loop >= banana_loops+1 && bananaGot >= GotNeeded && banana_gone < max_gone:
				print(current_loop, " ", banana_loops)
				_on_done_button_pressed()
			var bananaIn1 = banana.instantiate()
		
			banana_left_pin.add_child(bananaIn1)
			banana_left_pin.node_b = bananaIn1.get_path()
			
			bananaIn1.process_mode = Node.PROCESS_MODE_DISABLED
		
			var bananaIn2 = banana.instantiate()
		
		
		
			banana_right_pin.add_child(bananaIn2)
			banana_right_pin.node_b = bananaIn2.get_path()
			
			bananaIn2.process_mode = Node.PROCESS_MODE_DISABLED
			
			bananaIn2.get_node(bananaIn2.get_path()).banana_reduced.flip_v = true
			bananaIn2.get_node(bananaIn2.get_path()).banana_reduced.rotation = -PI/2
			await get_tree().create_timer(.5, false).timeout
			bananaIn1.process_mode = Node.PROCESS_MODE_INHERIT
			bananaIn2.process_mode = Node.PROCESS_MODE_INHERIT
	pass


func _on_banana_gone_body_entered(body):
	banana_gone += 1
	body.queue_free()
	if banana_gone >= max_gone:
		GameManager.ResetScene()
	pass # Replace with function body.


func _on_done_button_pressed():
	GameManager.StoryStage = 23
	GameManager.ChangeSceneNormal("res://Scenes/banana_cut.tscn")
	pass # Replace with function body.
