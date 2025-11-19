extends RigidBody2D

@export var rot_damp = 0.01
@export var max_rot_damp = 0.1
@export var rot_acc = 0.015
@export var acc = 10
@export var max_speed = 100

signal movement_stats_changed(speed:float, direction:float)

var base_linear_damp:float
var is_accelerating:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_linear_damp = linear_damp
	linear_damp = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	is_accelerating = false
	#print(linear_velocity.length())
	if Input.is_action_pressed("accelerate"):
		var forward_direction = Vector2.RIGHT.rotated(rotation)
		apply_central_force(acc * forward_direction)
		is_accelerating = true
	
	if Input.is_action_pressed("deaccelerate"):
		var forward_direction = Vector2.LEFT.rotated(rotation)
		apply_central_force(acc * forward_direction)
		is_accelerating = true
		
	if Input.is_action_pressed("turn_left"):
		angular_velocity -= rot_acc
	
	if Input.is_action_pressed("turn_right"):
		angular_velocity += rot_acc	
	
	if Input.is_action_just_pressed("brake"):
		print("break")
		print("linear_damp:", linear_damp)
		print("base_linear_damp:", base_linear_damp)
		linear_damp = base_linear_damp if linear_damp == 0.0 else 0.0
	
	if is_accelerating == false and linear_velocity.length() < 2:
		linear_velocity = Vector2.ZERO
	
	movement_stats_changed.emit(linear_velocity.length(), rotation_degrees)
