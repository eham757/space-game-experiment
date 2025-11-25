extends RigidBody2D

@export var ship_stats: ShipStats

signal movement_stats_changed(speed:float, direction:float)
signal brake_toggled(is_braking:bool)

var base_linear_damp:float
var is_accelerating:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	linear_damp = ship_stats.speed_damp
	angular_damp = ship_stats.rot_damp

	base_linear_damp = linear_damp
	linear_damp = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	is_accelerating = false
	#print(linear_velocity.length())
	if Input.is_action_pressed("accelerate"):
		var forward_direction = Vector2.RIGHT.rotated(rotation)
		apply_central_force(ship_stats.acc * forward_direction)
		is_accelerating = true
	
	if Input.is_action_pressed("deaccelerate"):
		var forward_direction = Vector2.LEFT.rotated(rotation)
		apply_central_force(ship_stats.acc * forward_direction)
		is_accelerating = true
		
	if Input.is_action_pressed("turn_left"):
		angular_velocity -= ship_stats.rot_acc
	
	if Input.is_action_pressed("turn_right"):
		angular_velocity += ship_stats.rot_acc	
	
	if Input.is_action_just_pressed("brake"):
		linear_damp = base_linear_damp if linear_damp == 0.0 else 0.0
		brake_toggled.emit(linear_damp != 0.0)
	
	if is_accelerating == false and linear_velocity.length() < 2:
		linear_velocity = Vector2.ZERO

	#clamp speed
	if linear_velocity.length() > ship_stats.max_speed:
		linear_velocity = linear_velocity.normalized() * ship_stats.max_speed
	
	#clamp angular velocity
	if abs(angular_velocity) > ship_stats.max_rot_speed:
		angular_velocity = sign(angular_velocity) * ship_stats.max_rot_speed
	
	movement_stats_changed.emit(linear_velocity.length(), rotation_degrees)
