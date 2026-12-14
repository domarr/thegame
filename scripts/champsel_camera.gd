extends Camera2D

func on() -> void:
	enabled=true

func off() -> void:
	enabled=false
	
func _process(_delta: float) -> void:
	if Globals.champsel:
		on()
	else:
		off()
