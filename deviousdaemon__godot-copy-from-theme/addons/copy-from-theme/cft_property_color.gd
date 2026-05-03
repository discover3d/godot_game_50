extends EditorProperty

const ICON_COPY_FROM_THEME = preload("res://addons/copy-from-theme/icon_copy_from_theme.svg")

var color_picker := ColorPickerButton.new()
var cft_button := Button.new()
var last_picker_color: Color = Color.WHITE
var current_value
var updating: bool = false

#var was_checked: bool = false
var settings: EditorSettings

func _init() -> void:
	settings = EditorInterface.get_editor_settings()
	
	color_picker.flat = true
	
	cft_button.icon = ICON_COPY_FROM_THEME
	cft_button.tooltip_text = "Copy From Theme"
	
	var box_container := HBoxContainer.new()
	add_child(box_container)
	box_container.add_child(color_picker)
	box_container.add_child(cft_button)
	
	add_focusable(color_picker)
	add_focusable(color_picker.get_picker())
	
	color_picker.color_changed.connect(_on_color_picker_color_changed)
	color_picker.get_popup().about_to_popup.connect(_on_color_picker_about_to_popup.bind(color_picker.get_picker()))
	color_picker.popup_closed.connect(_on_color_picker_closed)
	cft_button.pressed.connect(_on_button_pressed)
	
	pass

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_ENTER_TREE, NOTIFICATION_THEME_CHANGED:
			color_picker.custom_minimum_size = Vector2(0, get_theme_constant("color_picker_button_height", "Editor"))
			color_picker.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			pass

func _update_property() -> void:
	if updating: return
	# Read the current value from the property.
	var new_value = get_edited_object()[get_edited_property()]
	if (new_value == current_value):
		return
	
	# Update the control with the new value.
	updating = true
	current_value = new_value
	if not checked:
		color_picker.color = Color.BLACK
	else:
		var p_color: Color
		if not current_value is Color:
			var control: Control = get_edited_object() as Control
			var prop_name: StringName = get_edited_property().replace("theme_override_colors/", "")
			p_color = control.get_theme_color(prop_name, control.get_class())
		else:
			p_color = current_value
		color_picker.color = p_color
	updating = false
	pass

func _on_button_pressed() -> void:
	if updating: return
	var control: Control = get_edited_object() as Control
	var prop_name: StringName = get_edited_property().replace("theme_override_colors/", "")
	var default_property_color: Color = control.get_theme_color(prop_name, control.get_class())
	current_value = default_property_color
	
	updating = true
	color_picker.color = default_property_color
	updating = false
	
	emit_changed(get_edited_property(), current_value)
	pass

func _on_color_picker_color_changed(color: Color) -> void:
	if updating: return
	if current_value is Color and (current_value as Color).is_equal_approx(color): return
	current_value = color
	emit_changed(get_edited_property(), current_value, "", true)
	pass

func _on_color_picker_about_to_popup(picker: ColorPicker) -> void:
	if updating: return
	last_picker_color = color_picker.color
	picker.color_mode = settings.get_project_metadata("color_picker", "color_mode", settings.get_setting("interface/inspector/default_color_picker_mode"))
	picker.picker_shape = settings.get_project_metadata("color_picker", "picker_shape", settings.get_setting("interface/inspector/default_color_picker_shape"))
	pass

func _on_color_picker_closed() -> void:
	if updating: return
	if color_picker.color.is_equal_approx(last_picker_color):
		current_value = color_picker.color
		emit_changed(get_edited_property(), current_value)
	pass









