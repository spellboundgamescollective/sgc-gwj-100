extends Node2D

signal level_lost

@onready var ts_left:TouchScreenButton = $Ant/TouchScreenLeft
@onready var ts_right:TouchScreenButton = $Ant/TouchScreenRight
@onready var ts_down:TouchScreenButton = $Ant/TouchScreenDown
@onready var ts_up:TouchScreenButton = $Ant/TouchScreenUp

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		ts_left.hide()
		ts_right.hide()
		ts_down.hide()
		ts_up.hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.
