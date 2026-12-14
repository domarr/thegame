extends Camera2D

func _process(_delta: float) -> void:
	if Globals.champsel:
		enabled = true
	else:
		enabled = false
