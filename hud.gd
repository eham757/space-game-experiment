extends Control

@onready var label: Label = $CanvasLayer/Speed
@export var dataNode: Node #figure out true type as we are going to use a specific signal 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	dataNode.movement_stats_changed.connect( _on_movement_stats_changed)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_movement_stats_changed(speed:float, direction:float) -> void:
	label.text = "%06.1f m/s | heading: %03.0f" % [speed,direction] #str(speed) + " | " + str(direction)
