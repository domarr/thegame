extends Sprite2D

func show_win_screen() -> void:
	eval()
	print("show win screen called")
	visible = true

func eval() -> void:
	if Globals.level == 1 and Globals.time < 5:
		var tex = load("res://assests/winscreen stuff/godlike.png")
		if tex:
			texture = tex
