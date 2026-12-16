extends Node2D

signal level_lost

const BUFFER_MAX_SIZE = 360 # Buffer will store BUFFER_MAX_SIZE/60 seconds of player position at 60 tps
const TPS = 60 # Ticks per second in _physics_process()

@export var allies:Array[CharacterBody2D] = []
@export var spacing:float = 0.25 # How far apart in seconds each ally will be
@export var speed:float = 300

var player_buffer:Array[Vector2] = []
var tick_spacing:int = roundi(TPS*spacing)
var counter:int = 0

@onready var ts_left:TouchScreenButton = $Ant/TouchScreenLeft
@onready var ts_right:TouchScreenButton = $Ant/TouchScreenRight
@onready var ts_down:TouchScreenButton = $Ant/TouchScreenDown
@onready var ts_up:TouchScreenButton = $Ant/TouchScreenUp
@onready var player:Player = $Ant

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		ts_left.hide()
		ts_right.hide()
		ts_down.hide()
		ts_up.hide()

func _physics_process(delta:float) -> void:
	
	## LESS SMOOTH BUFFERING
	counter = counter + 1
	if counter % tick_spacing == 0:
		player_buffer.push_front(player.global_position) # Add player global position to buffer
		if player_buffer.size() > allies.size():
			for i:int in range(allies.size()):
			
				# Determine where the player was "spacing" seconds ago
				var target:Vector2 = player_buffer[i + 1]
			
				# Point the ally in that direction
				var direction:Vector2 = allies[i].global_position.direction_to(target)
			
				# Move the ally
				allies[i].velocity.x = direction.x * speed
				allies[i].velocity.y = 980 * delta * 3 + direction.y * speed
				allies[i].move_and_slide()
	else:
		for i:int in range(allies.size()):
			allies[i].velocity.y = 980 * delta * 3
			allies[i].move_and_slide()
			
	
	
	# First in, first out
	if player_buffer.size() > BUFFER_MAX_SIZE:
		player_buffer.pop_back()#

	## SMOOTH BUFFERING
	# Ensures there is space in the buffer to accomodate all allies
	#if (player_buffer.size() > tick_spacing * allies.size()) and counter == 10:
		#for i:int in range(allies.size()):
			#
			## Determine where the player was "spacing" seconds ago
			#var target:Vector2 = player_buffer[(i + 1) * tick_spacing]
			#
			## Point the ally in that direction
			#var direction:Vector2 = allies[i].global_position.direction_to(target)
			#
			## Move the ally
			#allies[i].velocity = direction * speed
			#allies[i].move_and_slide()
			#counter = 0
	#else:
		#counter = counter + 1
		#for i:int in range(allies.size()):
			#allies[i].move_and_slide()
				
func _on_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.

func _on_projectile_one_path_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.
