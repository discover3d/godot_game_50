extends VBoxContainer

var screen_size:Rect2
# Called when the node enters the scene tree for the first time.
func _ready():
	screen_size = get_viewport_rect()
	
	var a = get("theme_override_constants/separation")
	print(a)
	
	# This code sample assumes the current script is extending MarginContainer.
	var margin_value = 100
	add_theme_constant_override("margin_top", margin_value)
	add_theme_constant_override("margin_left", margin_value)
	add_theme_constant_override("margin_bottom", margin_value)
	add_theme_constant_override("margin_right", margin_value)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
