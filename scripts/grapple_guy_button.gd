extends Button

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Globals.champsel:
		visible = true
	else:
		visible = false

func _on_pressed() -> void:
	Globals.canmove = true
	Globals.champsel = false
	Globals.champ = "grapple"
