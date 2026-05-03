extends EditorProperty

const ICON_COPY_FROM_THEME = preload("res://addons/copy-from-theme/icon_copy_from_theme.svg")

var spinbox := EditorSpinSlider.new()
var cft_button := Button.new()
var current_value
var updating: bool = false
var theme_property_type: String = "constant"

func _init(t_prop_type: String = "constant", min_value: float = 0.0, max_value: float = 0.0, value_step: float = 1.0, or_greater: bool = true, or_lesser: bool = false) -> void:
	theme_property_type = t_prop_type
	
	spinbox.flat = true
	spinbox.get_line_edit()
	spinbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	spinbox.min_value = min_value
	spinbox.max_value = max_value
	spinbox.step = value_step
	spinbox.allow_greater = or_greater
	spinbox.allow_lesser = or_lesser
	
	
	cft_button.icon = ICON_COPY_FROM_THEME
	cft_button.tooltip_text = "Copy From Theme"
	
	var box_container := HBoxContainer.new()
	add_child(box_container)
	
	box_container.add_child(spinbox)
	box_container.add_child(cft_button)
	
	add_focusable(spinbox)
	
	spinbox.value_changed.connect(_value_changed)
	cft_button.pressed.connect(_on_button_pressed)
	
	pass

func _notification(what: int) -> void:
	match what:
		NOTIFICATION_ENTER_TREE, NOTIFICATION_THEME_CHANGED:
			
			pass

func _value_changed(val: float) -> void:
	if updating: return
	current_value = val
	emit_changed(get_edited_property(), current_value)
	pass

func _update_property() -> void:
	current_value = get_edited_object()[get_edited_property()]
	
	if not checked:
		spinbox.set_value_no_signal(0.0)
	else:
		if current_value is float or current_value is int:
			spinbox.set_value_no_signal(float(current_value))
	pass

func _on_button_pressed() -> void:
	if updating: return
	var control: Control = get_edited_object() as Control
	 
	var prop_name: StringName = get_edited_property().replace("theme_override_" + theme_property_type + "s/", "")
	var default_property_value: Variant = control.call("get_theme_" + theme_property_type, prop_name, get_edited_object().get_class())
	current_value = default_property_value
	
	spinbox.set_value_no_signal(float(current_value))
	
	emit_changed(get_edited_property(), current_value)
	pass












