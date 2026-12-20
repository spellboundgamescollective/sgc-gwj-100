extends Node2D

signal level_lost

const BUFFER_MAX_SIZE = 360 # Buffer will store BUFFER_MAX_SIZE/60 seconds of player position at 60 tps
const TPS = 60 # Ticks per second in _physics_process()

@export var spacing:float = 0.3 # How far apart in seconds each ally will be
@export var ally_speed:float = 300
@export var allies:Array[Ally] = []
@export var enemies:Array[Enemy] = []
@export var player_buffer:Array[Vector2] = []


var cages:Array[StringName] = ["cage1", "cage2"]
var tick_spacing:int = roundi(TPS*spacing)
var counter:int = 0
var win_condition:bool = false

@onready var ts_left:TouchScreenButton = $Ant/TouchScreenLeft
@onready var ts_right:TouchScreenButton = $Ant/TouchScreenRight
@onready var ts_down:TouchScreenButton = $Ant/TouchScreenDown
@onready var ts_up:TouchScreenButton = $Ant/TouchScreenUp
@onready var player:Player = $Ant
@onready var game_anim:AnimationPlayer = $GameAnimations
@onready var final_anim:AnimationPlayer = $FinalScene/FinalSceneAnimationPlayer
@onready var block:StaticBody2D = $Block

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not DisplayServer.is_touchscreen_available():
		ts_left.hide()
		ts_right.hide()
		ts_down.hide()
		ts_up.hide()
	
	final_anim.play("final")
	

func _process(_delta:float) -> void:
	pass
	#if Input.is_action_pressed("interact"):
		#game_anim.play("collective_attack")
		

func _physics_process(_delta:float) -> void:
	player_buffer.push_front(player.global_position)# Add player global position to buffer
 
	# We need to determine when the ally is in the same location as the player
	if player_buffer.size() > allies.size() * tick_spacing and allies.size() > 0:
		for i:int in range(allies.size()):
		
			# Determine where the player was "spacing" seconds ago
			var target:Vector2 = player_buffer[(i + 1) * tick_spacing]
			
			if target == player.global_position:
				var tween:Tween = create_tween()
				tween.tween_property(allies[i], "global_position", target - Vector2(50*(i+1), 0), 0.2)
				allies[i].stop_animation()
			else:
				allies[i].global_position = target
			

	# First in, first out
	if player_buffer.size() > BUFFER_MAX_SIZE:
		player_buffer.pop_back()
		
func _on_ant_player_dies() -> void:
	await player.death_anim()
	level_lost.emit()
	pass # Replace with function body.

func _on_projectile_one_path_ant_player_dies() -> void:
	await player.death_anim()
	level_lost.emit()
	pass # Replace with function body.

func _on_ant_attach_ally(ally: Ally) -> void:
	if !allies.has(ally):
		allies.push_back(ally)
	pass # Replace with function body.

func _on_ant_kill_enemy(enemy:Enemy) -> void:
	if !enemies.has(enemy):
		var enemy_copy:Enemy = enemy.duplicate()
		enemies.push_back(enemy_copy)
		game_anim.play("collective_attack")
		await game_anim.animation_finished
	enemy.queue_free()
	pass # Replace with function body.

func _on_enemy_ant_player_dies() -> void:
	for ally in allies:
		ally.death_anim()
	await player.death_anim()
	await get_tree().create_timer(0.2).timeout
	level_lost.emit()


func _on_final_scene_trigger_body_entered(body: Node2D) -> void:
	if(body is Player):
		final_anim.play("final") 


func _on_ant_win_condition() -> void:
	win_condition = true
	block.queue_free()
