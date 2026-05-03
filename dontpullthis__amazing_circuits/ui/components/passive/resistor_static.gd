extends "res://ui/components/base_component.gd"

func _draw():
	draw_line(Vector2(0, 20), Vector2(10, 20), Color.BLUE)
	draw_rect(Rect2(10, 15, 20, 10), Color.BLUE, false)
	draw_line(Vector2(40, 20), Vector2(30, 20), Color.BLUE)
