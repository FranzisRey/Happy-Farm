extends Control

@onready var _continue = $Continue
@onready var _setting = $Setting
@onready var _exit = $Exit

signal _continue_signal
signal _setting_signal
signal _exit_signal
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	_continue.disabled = !visible
	_setting.disabled = !visible
	_exit.disabled = !visible
	pass


func _on_continue_button_down():
	GameManager.click.play()
	_continue_signal.emit()
	pass # Replace with function body.


func _on_setting_button_down():
	GameManager.click.play()
	$"Volume Sliders".visible = !$"Volume Sliders".visible
	_setting_signal.emit()
	pass # Replace with function body.


func _on_exit_button_down():
	GameManager.click.play()
	get_tree().quit()
	_exit_signal.emit()
	pass # Replace with function body.
