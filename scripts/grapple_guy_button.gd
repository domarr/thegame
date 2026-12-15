extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.



func _on_pressed() -> void:
	Globals.canmove = true
	$"../../../level/player/player camera".on()
	Globals.champsel = false
	Globals.champ = "grapple"
