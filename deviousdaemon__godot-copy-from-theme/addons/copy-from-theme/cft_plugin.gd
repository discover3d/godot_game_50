@tool
extends EditorPlugin

var inspector_plugin: EditorInspectorPlugin

func _enter_tree() -> void:
	#OS.execute("cls", [])
	# Initialization of the plugin goes here.
	inspector_plugin = preload("res://addons/copy-from-theme/cft_inspector_plugin.gd").new()
	add_inspector_plugin(inspector_plugin)
	#var type_strings: Array[String] = []
	#for c_name in ClassDB.get_inheriters_from_class("Control"):
		#if not ClassDB.can_instantiate(c_name): continue
		#
		#var class_object: Control = ClassDB.instantiate(c_name) as Control
		#
		#if not is_instance_valid(class_object):
			#continue
		#for prop_dict in class_object.get_property_list():
			#var prop_name: String = prop_dict.name
			#if prop_name.begins_with("theme_override"):
				#
				#prop_name = prop_name.replace("theme_override_", "")
				#if prop_name.contains("/"):
					#prop_name = prop_name.substr(0, prop_name.find("/"))
				#if prop_name.ends_with("s"):
					#prop_name = prop_name.substr(0, prop_name.length() - 1)
				#if prop_name.ends_with("style"):
					#prop_name += "box"
				#var type_string: String = type_string(typeof(class_object.call("get_theme_" + prop_name, prop_dict.name, c_name)))
				#
				#if not type_strings.has(type_string):
					#type_strings.append(type_string)
	#
	#print(type_strings)
	pass


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	remove_inspector_plugin(inspector_plugin)
	pass
