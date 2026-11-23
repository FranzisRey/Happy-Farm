extends Area2D

var gotUnpause = false
var isPaused = false
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if !GameManager.isPaused && isPaused:
		print("yeah")
		gotUnpause = true
		$Timer.start()
	global_position = get_global_mouse_position()
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		for body in get_overlapping_bodies():
			if body.is_in_group("Egg"):
				var direction: Vector2 = global_position - body.global_position
				var distance: float = direction.length()
				direction = direction.normalized()
				if !GameManager.isPaused && $Timer.is_stopped():
					print("werp")
					body.linear_velocity =  distance * direction * 1000 * delta
	gotUnpause = false
	isPaused = GameManager.isPaused
	pass
