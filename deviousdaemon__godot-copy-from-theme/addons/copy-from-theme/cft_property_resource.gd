extends EditorProperty

const ICON_COPY_FROM_THEME = preload("res://addons/copy-from-theme/icon_copy_from_theme.svg")

var resource_picker := EditorResourcePicker.new()
var cft_button := Button.new()
var current_value: Resource
var updating: bool = false
var theme_property_type: String = "constant"

#var was_checked: bool = false

func _init(t_prop_type: String = "constant", resource_type: String = "") -> void:
	theme_property_type = t_prop_type
	
	resource_picker.base_type = resource_type
	resource_picker.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	
	cft_button.icon = ICON_COPY_FROM_THEME
	cft_button.tooltip_text = "Copy From Theme"
	
	var box_container := HBoxContainer.new()
	add_child(box_container)
	
	box_container.add_child(resource_picker)
	box_container.add_child(cft_button)
	
	add_focusable(resource_picker)
	
	resource_picker.resource_changed.connect(_on_resource_picker_resource_changed)
	cft_button.pressed.connect(_on_button_pressed)
	
	pass

func _on_resource_picker_resource_changed(resource: Resource) -> void:
	if updating: return
	current_value = resource
	emit_changed(get_edited_property(), current_value)
	pass

func _update_property() -> void:
	if updating: return
	current_value = get_edited_object()[get_edited_property()]
	
	updating = true
	
	if not checked:
		resource_picker.edited_resource = null
		pass
	else:
		if is_instance_valid(current_value):
			resource_picker.edited_resource = current_value
	
	updating = false
	pass

func _on_button_pressed() -> void:
	if updating: return
	var control: Control = get_edited_object() as Control
	 
	var prop_name: StringName = get_edited_property().replace("theme_override_" + theme_property_type + "s/", "")
	var default_property_value: Variant = control.call("get_theme_" + theme_property_type, prop_name, get_edited_object().get_class())
	current_value = default_property_value
	
	updating = true
	
	resource_picker.edited_resource = current_value
	
	updating = false
	
	emit_changed(get_edited_property(), current_value)
	pass












