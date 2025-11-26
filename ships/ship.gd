extends RigidBody2D
class_name Ship

## Emitted when ship velocity or rotation changes
signal movement_stats_changed(speed: float, direction: float)
## Emitted when braking state toggles
signal brake_toggled(is_braking: bool)

const STOP_VELOCITY_THRESHOLD: float = 2.0

@export var ship_stats: ShipStats

var base_linear_damp: float
var is_accelerating: bool = false

func _ready() -> void:
	if ship_stats == null:
		push_error("Ship requires ship_stats to be set!")
		return
	
	linear_damp = ship_stats.speed_damp
	angular_damp = ship_stats.rot_damp
	base_linear_damp = linear_damp
	linear_damp = 0

func _physics_process(_delta: float) -> void:
	is_accelerating = false
	
	_handle_input()
	_handle_rotation()
	_handle_braking()
	_apply_velocity_damping()
	_clamp_velocities()
	
	movement_stats_changed.emit(linear_velocity.length(), rotation_degrees)

## Override this method to customize input handling for AI/player
func _handle_input() -> void:
	pass

## Override this method to customize rotation behavior
func _handle_rotation() -> void:
	pass

## Override this method to customize braking behavior
func _handle_braking() -> void:
	pass

## Accelerate the ship by the given amount
func accelerate(amount: float) -> void:
	var forward_direction = Vector2.RIGHT.rotated(rotation)
	apply_central_force(ship_stats.acc * forward_direction * amount)
	is_accelerating = true

## Rotate the ship by the given amount
func rotate_ship(amount: float) -> void:
	angular_velocity += ship_stats.rot_acc * amount

## Toggle braking on/off
func toggle_brake() -> void:
	linear_damp = base_linear_damp if linear_damp == 0.0 else 0.0
	brake_toggled.emit(linear_damp != 0.0)

## Apply damping when not accelerating and velocity is low
func _apply_velocity_damping() -> void:
	if is_accelerating == false and linear_velocity.length() < STOP_VELOCITY_THRESHOLD:
		linear_velocity = Vector2.ZERO

## Clamp linear and angular velocities to max values
func _clamp_velocities() -> void:
	if linear_velocity.length() > ship_stats.max_speed:
		linear_velocity = linear_velocity.normalized() * ship_stats.max_speed
	
	if abs(angular_velocity) > ship_stats.max_rot_speed:
		angular_velocity = sign(angular_velocity) * ship_stats.max_rot_speed
