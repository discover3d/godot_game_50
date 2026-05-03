extends "res://ui/components/base_component.gd"

func _draw():
	draw_line(Vector2(0, 20), Vector2(15, 20), Color.BLUE)
	draw_line(Vector2(25, 20), Vector2(40, 20), Color.BLUE)
	draw_line(Vector2(15, 0), Vector2(15, 40), Color.BLUE)
	draw_line(Vector2(25, 0), Vector2(25, 40), Color.BLUE)

