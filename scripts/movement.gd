extends CharacterBody2D

signal speed_to_display
signal reset
var can_dash = true
var is_sliding = false

func _process(_delta: float) -> void:
	if Globals.champ == "dash":
		pass
		#Globals.min_jump_velocity = 15
		
	if Input.is_action_just_pressed("reset"):
		position = Vector2(-300, 20)
		reset.emit()
		
		
	if is_on_floor():
		can_dash = true

func _physics_process(delta: float) -> void:
	# 1. Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# 2. Air acceleration / Max speed management
	if not is_on_floor():
		Globals.max_speed += Globals.air_accel
	elif not is_sliding: #while yes i did remove sliding this breaks the movement when deleted FIXING IT LATERRRRR LOL
		Globals.max_speed = 700.0

	# 3. Jump logic
	#if you hold jump and dash weird things happen with ur veolcity FIXING IT LATERRRRRR
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = Globals.jump_velocity

	if Input.is_action_just_released("jump") and velocity.y < Globals.min_jump_velocity:
		velocity.y = Globals.min_jump_velocity

	# 4. Movement input & Friction
	var direction := Input.get_axis("left", "right")
	
	if direction != 0:
		velocity.x = move_toward(velocity.x, direction * Globals.max_speed, Globals.acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, Globals.friction * delta)

	# 5. Ability Handling (Dash / Wavedash)
	#this feels like it does nothing when alreadly moving fast FIXING IT LATER
	if Input.is_action_just_pressed("ability"):
		if Globals.champ == "dash" and !is_on_floor() and can_dash:
			print("dash")
			var dash_input = Input.get_vector("left", "right", "up", "down")
			var dash_speed = 1000 
			
			if dash_input != Vector2.ZERO:
				velocity = dash_input.normalized() * dash_speed
			else:
				var facing_dir = 1.0 if velocity.x >= 0 else -1.0
				velocity = Vector2(facing_dir * dash_speed, 0)
				
			can_dash = false
			
	
	if(Globals.canmove):
		move_and_slide()
	
	
	speed_to_display.emit(velocity)
	
	


func _on_reset() -> void:
	velocity = Vector2(0,0)
