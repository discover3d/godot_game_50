extends EditorInspectorPlugin

const PropertyHintStrings: PackedStringArray = [
	"PROPERTY_HINT_NONE",
	"PROPERTY_HINT_RANGE",
	"PROPERTY_HINT_ENUM",
	"PROPERTY_HINT_ENUM_SUGGESTION",
	"PROPERTY_HINT_ENUM",
	"PROPERTY_HINT_EXP_EASING",
	"PROPERTY_HINT_LINK",
	"PROPERTY_HINT_FLAGS",
	"PROPERTY_HINT_ENUM",
	"PROPERTY_HINT_LAYERS_2D_RENDER",
	"PROPERTY_HINT_LAYERS_2D_PHYSICS",
	"PROPERTY_HINT_LAYERS_2D_NAVIGATION",
	"PROPERTY_HINT_LAYERS_3D_RENDER",
	"PROPERTY_HINT_LAYERS_3D_PHYSICS",
	"PROPERTY_HINT_LAYERS_3D_NAVIGATION",
	"PROPERTY_HINT_LAYERS_AVOIDANCE",
	"PROPERTY_HINT_FILE",
	"PROPERTY_HINT_DIR",
	"PROPERTY_HINT_GLOBAL_FILE",
	"PROPERTY_HINT_GLOBAL_DIR",
	"PROPERTY_HINT_RESOURCE_TYPE",
	"PROPERTY_HINT_MULTILINE_TEXT",
	"PROPERTY_HINT_EXPRESSION",
	"PROPERTY_HINT_PLACEHOLDER_TEXT",
	"PROPERTY_HINT_COLOR_NO_ALPHA",
	"PROPERTY_HINT_OBJECT_ID",
	"PROPERTY_HINT_TYPE_STRING",
	"PROPERTY_HINT_RANGE",
	"PROPERTY_HINT_ENUM",
	"PROPERTY_HINT_ENUM",
	"PROPERTY_HINT_FILE",
	"PROPERTY_HINT_RESOURCE_TYPE",
	"PROPERTY_HINT_MULTILINE_TEXT",
	"PROPERTY_HINT_RANGE",
	"PROPERTY_HINT_RESOURCE_TYPE",
	"PROPERTY_HINT_NODE_PATH_TO_EDITED_NODE",
	"PROPERTY_HINT_OBJECT_TOO_BIG",
	"PROPERTY_HINT_NODE_PATH_VALID_TYPES",
	"PROPERTY_HINT_SAVE_FILE",
	"PROPERTY_HINT_GLOBAL_SAVE_FILE",
	"PROPERTY_HINT_INT_IS_OBJECTID",
	"PROPERTY_HINT_INT_IS_POINTER",
	"PROPERTY_HINT_ARRAY_TYPE",
	"PROPERTY_HINT_DICTIONARY_TYPE",
	"PROPERTY_HINT_LOCALE_ID",
	"PROPERTY_HINT_LOCALIZABLE_STRING",
	"PROPERTY_HINT_NODE_TYPE",
	"PROPERTY_HINT_HIDE_QUATERNION_EDIT",
	"PROPERTY_HINT_PASSWORD",
	"PROPERTY_HINT_TOOL_BUTTON",
	"PROPERTY_HINT_ONESHOT",
	"PROPERTY_HINT_MAX"
]

const UsageFlagStrings: Dictionary[int, String] = {
	0 : "PROPERTY_USAGE_NONE",
	2 : "PROPERTY_USAGE_STORAGE, PROPERTY_USAGE_NO_EDITOR",
	4 : "PROPERTY_USAGE_EDITOR",
	6 : "PROPERTY_USAGE_DEFAULT",
	8 : "PROPERTY_USAGE_INTERNAL",
	16 : "PROPERTY_USAGE_CHECKABLE",
	32 : "PROPERTY_USAGE_CHECKED",
	64 : "PROPERTY_USAGE_GROUP",
	128 : "PROPERTY_USAGE_CATEGORY",
	256 : "PROPERTY_USAGE_SUBGROUP",
	512 : "PROPERTY_USAGE_CLASS_IS_BITFIELD",
	1024 : "PROPERTY_USAGE_NO_INSTANCE_STATE",
	2048 : "PROPERTY_USAGE_RESTART_IF_CHANGED",
	4096 : "PROPERTY_USAGE_SCRIPT_VARIABLE",
	8192 : "PROPERTY_USAGE_STORE_IF_NULL",
	16384 : "PROPERTY_USAGE_UPDATE_ALL_IF_MODIFIED",
	32768 : "PROPERTY_USAGE_SCRIPT_DEFAULT_VALUE",
	65536 : "PROPERTY_USAGE_CLASS_IS_ENUM",
	131072 : "PROPERTY_USAGE_NIL_IS_VARIANT",
	262144 : "PROPERTY_USAGE_ARRAY",
	524288 : "PROPERTY_USAGE_ALWAYS_DUPLICATE",
	1048576 : "PROPERTY_USAGE_NEVER_DUPLICATE",
	2097152 : "PROPERTY_USAGE_HIGH_END_GFX",
	4194304 : "PROPERTY_USAGE_NODE_PATH_FROM_SCENE_ROOT",
	8388608 : "PROPERTY_USAGE_RESOURCE_NOT_PERSISTENT",
	16777216 : "PROPERTY_USAGE_KEYING_INCREMENTS",
	33554432 : "PROPERTY_USAGE_DEFERRED_SET_RESOURCE",
	67108864 : "PROPERTY_USAGE_EDITOR_INSTANTIATE_OBJECT",
	134217728 : "PROPERTY_USAGE_EDITOR_BASIC_SETTING",
	268435456 : "PROPERTY_USAGE_READ_ONLY",
	536870912 : "PROPERTY_USAGE_SECRET"
}

const EditorPropertyColor: GDScript = preload("res://addons/copy-from-theme/cft_property_color.gd")
const EditorPropertyNumerical: GDScript = preload("res://addons/copy-from-theme/cft_property_numerical.gd")
const EditorPropertyResource: GDScript = preload("res://addons/copy-from-theme/cft_property_resource.gd")

func _can_handle(object: Object) -> bool:
	if object is Control: return true
	return false

func _parse_begin(object: Object) -> void: pass

func _parse_category(object: Object, category: String) -> void: pass

func _parse_property(object: Object, type: Variant.Type, name: String, hint_type: PropertyHint, hint_string: String, usage_flags: int, wide: bool) -> bool:
	if not object is Control: return false
	if not name.begins_with("theme_override_"): return false
	var t_prop_name: String = name.replace("theme_override_", "")
	if t_prop_name.contains("/"):
		t_prop_name = t_prop_name.substr(0, t_prop_name.find("/") - 1)
	if t_prop_name.ends_with("style"):
		t_prop_name += "box"
	match type:
		TYPE_COLOR:
			add_property_editor(name, EditorPropertyColor.new())
			return true
		TYPE_INT, TYPE_FLOAT:
			if hint_type == PROPERTY_HINT_RANGE and not hint_string.is_empty() and hint_string.contains(","):
				# TODO translate hint_string to min, max, step, or_greater, and or_lesser values, if included
				var hint_split: PackedStringArray = hint_string.split(",")
				var min_value: float = hint_split[0].to_float()
				var max_value: float = hint_split[1].to_float()
				var step: float = 1.0
				var or_greater: bool = false
				var or_lesser: bool = false
				if hint_split.size() > 2:
					step = hint_split[2].to_float()
				if hint_split.find("or_greater") != -1:
					or_greater = true
				if hint_split.find("or_lesser") != -1:
					or_lesser = true
				
				add_property_editor(name, EditorPropertyNumerical.new(t_prop_name, min_value, max_value, step, or_greater, or_lesser))
			else:
				add_property_editor(name, EditorPropertyNumerical.new(t_prop_name))
			return true
		TYPE_OBJECT:
			if hint_type == PROPERTY_HINT_RESOURCE_TYPE:
				add_property_editor(name, EditorPropertyResource.new(t_prop_name, hint_string))
				return true
			pass
	#print("Name: ", name)
	#print("\tType: ", type_string(type))
	#print("\tProperty Hint: ", PropertyHintStrings[hint_type])
	#print("\tHint String", hint_string)
	#print("\tUsage Flag(s)", UsageFlagStrings[usage_flags] if UsageFlagStrings.has(usage_flags) else "none")
	#print("\tWide: ", wide, "\n\n")
	return false

func _parse_end(object: Object) -> void: pass
