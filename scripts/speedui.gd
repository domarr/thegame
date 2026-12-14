extends Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func off():
	visible = false

func _on_player_speed_to_display(speed) -> void:
	text=str(speed)
