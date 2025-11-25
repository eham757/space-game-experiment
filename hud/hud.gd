extends Control

@onready var speed_label: Label = $CanvasLayer/SpeedLabel
@onready var brake_label: Label = $CanvasLayer/BrakeLabel
@export var dataNode: Node #figure out true type as we are going to use a specific signal 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dataNode.movement_stats_changed.connect( _on_movement_stats_changed)
	dataNode.brake_toggled.connect( _on_brake_toggled)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_movement_stats_changed(speed:float, direction:float) -> void:
	speed_label.text = "%06.1f m/s | heading: %03.0f" % [speed,direction] #str(speed) + " | " + str(direction)

func _on_brake_toggled(is_braking:bool) -> void:
	brake_label.visible = is_braking
