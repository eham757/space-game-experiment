extends Ship

## Called every frame. 'delta' is the elapsed time since the previous frame.
func _handle_input() -> void:
	if Input.is_action_pressed("accelerate"):
		accelerate(1)
	
	if Input.is_action_pressed("deaccelerate"):
		accelerate(-1)

func _handle_rotation() -> void:
	if Input.is_action_pressed("turn_left"):
		rotate_ship(-1)
	
	if Input.is_action_pressed("turn_right"):
		rotate_ship(1)

func _handle_braking() -> void:
	if Input.is_action_just_pressed("brake"):
		toggle_brake()
