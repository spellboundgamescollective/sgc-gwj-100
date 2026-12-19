extends Node2D

signal level_lost

const BUFFER_MAX_SIZE = 360 # Buffer will store BUFFER_MAX_SIZE/60 seconds of player position at 60 tps
const TPS = 60 # Ticks per second in _physics_process()

@export var spacing:float = 0.3 # How far apart in seconds each ally will be
@export var ally_speed:float = 300

var player_buffer:Array[Vector2] = []
var cages:Array[StringName] = ["cage1", "cage2"]
var allies:Array[CharacterBody2D] = []

var tick_spacing:int = roundi(TPS*spacing)
var counter:int = 0
var tween:Tween = create_tween() 

@onready var ts_left:TouchScreenButton = $Ant/TouchScreenLeft
@onready var ts_right:TouchScreenButton = $Ant/TouchScreenRight
@onready var ts_down:TouchScreenButton = $Ant/TouchScreenDown
@onready var ts_up:TouchScreenButton = $Ant/TouchScreenUp
@onready var player:Player = $Ant
@onready var ally1:CharacterBody2D = $AllyNodes/Ally1
@onready var ally2:CharacterBody2D = $AllyNodes/Ally2
@onready var ally3:CharacterBody2D = $AllyNodes/Ally3
@onready var ally4:CharacterBody2D = $AllyNodes/Ally4
@onready var ally5:CharacterBody2D = $AllyNodes/Ally5
@onready var enemy1:Node2D = $EnemyNodes/Enemy1
@onready var enemy2:Node2D = $EnemyNodes/Enemy2


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		ts_left.hide()
		ts_right.hide()
		ts_down.hide()
		ts_up.hide()

func _physics_process(delta:float) -> void:
	player_buffer.push_front(player.global_position) # Add player global position to buffer
	if player_buffer.size() > allies.size() * tick_spacing and allies.size() > 0:
		for i:int in range(allies.size()):
		
			# Determine where the player was "spacing" seconds ago
			var target:Vector2 = player_buffer[(i + 1) * tick_spacing]
			allies[i].global_position = target
				
	# First in, first out
	if player_buffer.size() > BUFFER_MAX_SIZE:
		player_buffer.pop_back()
		
func _on_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.

func _on_projectile_one_path_ant_player_dies() -> void:
	level_lost.emit()
	pass # Replace with function body.

func _on_cage_1_body_entered(body: Node2D) -> void:
	if (body is Player and "cage1" in cages):
		allies.push_back(ally1)
		cages.pop_at(cages.find("cage1"))
		
	print("Hello")

func _on_cage_2_body_entered(body: Node2D) -> void:
	if (body is Player):
		allies.push_back(ally2)
		


func _on_ant_attach_ally(ally_number: int) -> void:
	var ally:CharacterBody2D
	match ally_number:
		0:
			return
		1:
			ally = ally1
		2:
			ally = ally2
	#if !allies.has(ally):
		#allies.push_back(ally)
	pass # Replace with function body.


func _on_ant_kill_enemy(enemy_number: int) -> void:
	var enemy:Node2D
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
