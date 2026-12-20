extends Node2D

signal level_lost

const BUFFER_MAX_SIZE = 360 # Buffer will store BUFFER_MAX_SIZE/60 seconds of player position at 60 tps
const TPS = 60 # Ticks per second in _physics_process()

@export var spacing:float = 0.3 # How far apart in seconds each ally will be
@export var ally_speed:float = 300
@export var allies:Array[Ally] = []
@export var enemies:Array[Enemy] = []

var player_buffer:Array[Vector2] = []
var cages:Array[StringName] = ["cage1", "cage2"]
var tick_spacing:int = roundi(TPS*spacing)
var counter:int = 0

@onready var ts_left:TouchScreenButton = $Ant/TouchScreenLeft
@onready var ts_right:TouchScreenButton = $Ant/TouchScreenRight
@onready var ts_down:TouchScreenButton = $Ant/TouchScreenDown
@onready var ts_up:TouchScreenButton = $Ant/TouchScreenUp
@onready var player:Player = $Ant
@onready var ally1:CharacterBody2D = $CageNodes/Cage1/Ally1
@onready var ally2:CharacterBody2D = $CageNodes/Cage2/Ally2
@onready var ally3:CharacterBody2D = $CageNodes/Cage3/Ally3
@onready var ally4:CharacterBody2D = $CageNodes/Cage4/Ally4
@onready var ally5:CharacterBody2D = $CageNodes/Cage5/Ally5
@onready var enemy1:Enemy = $EnemyNodes/Enemy1
@onready var enemy2:Enemy = $EnemyNodes/Enemy2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		ts_left.hide()
		ts_right.hide()
		ts_down.hide()
		ts_up.hide()

func _physics_process(_delta:float) -> void:
	player_buffer.push_front(player.global_position)# Add player global position to buffer

	# We need to determine when the ally is in the same location as the player
	if player_buffer.size() > allies.size() * tick_spacing and allies.size() > 0:
		for i:int in range(allies.size()):
		
			# Determine where the player was "spacing" seconds ago
			var ally_current:Ally = allies[i]
			var target:Vector2 = player_buffer[(i + 1) * tick_spacing]
			
			if target == player.global_position:
				var tween:Tween = create_tween()
				tween.tween_property(ally_current, "global_position", target - Vector2(50*(i+1), 0), 0.2)
				ally_current.stop_animation()
			else:
				ally_current.global_position = target
			

	# First in, first out
	if player_buffer.size() > BUFFER_MAX_SIZE:
		player_buffer.pop_back()
		
func _on_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.

func _on_projectile_one_path_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.

func _on_ant_attach_ally(ally_number: int) -> void:
	var ally:CharacterBody2D
	match ally_number:
		0:
			return
		1:
			ally = ally1
		2:
			ally = ally2
		3:
			ally = ally3
		4:
			ally = ally4
		5:
			ally = ally5
	if !allies.has(ally):
		allies.push_back(ally)
	pass # Replace with function body.

func _on_ant_kill_enemy(enemy:Enemy) -> void:
	var enemy:Enemy = get_node("EnemyNodes/Enemy" + str(enemy_number))
	
			
	match enemy_number:
		0:
			return
		1:
			if(allies.size() == 1):
				enemy = enemy1
			else:
				return
		2:
			enemy = enemy2
	
	enemy.hide()
	pass # Replace with function body.

func _on_enemy_ant_player_dies() -> void:
	level_lost.emit()
