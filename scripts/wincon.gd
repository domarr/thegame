extends Node
#throws 3 errors BUTT it works and it breaks when i touch it
#do what you will with this information 
@onready var winscreen: Sprite2D = $"../../jhkjhk/CanvasLayer/winscreen"
@onready var winscreencamera: Camera2D = $"../../jhkjhk/CanvasLayer/winscreen/winscreencamera"
@onready var playercamera: Camera2D = $"../player/player camera"

func _on_static_body_2d_body_entered(body: Node2D) -> void:
	if body == $"../player":
		winscreen.show_win_screen() #neither of these work ?????????
		winscreen.visible = true
		$"../../ui/time".off()
		$"../../ui/speed".off()
		Globals.canmove=false
		print(Globals.canmove)
		Globals.timerstop()
		winscreencamera.enabled=true
		playercamera.enabled=false
