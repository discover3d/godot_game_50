extends Control

var is_drag_enabled = false
var grabbed_offset = Vector2()

func _process(delta):
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and is_drag_enabled:
		position = get_global_mouse_position() + grabbed_offset


func _gui_input(event):
	if event is InputEventMouseButton:
		is_drag_enabled = event.pressed
		grabbed_offset = position - get_global_mouse_position()

func _get_minimum_size():
	return Vector2(40, 40)
