class_name Ally

extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
   
@export var ally_number:int = 0
@export var blend_position:float = 0.0

#var prev_position:Array[Vector2] = [Vector2(0,0), Vector2(0,0), Vector2(0,0), Vector2(0,0), Vector2(0,0)]
#var pos_diff:Array[Vector2] = [Vector2(0,0), Vector2(0,0), Vector2(0,0), Vector2(0,0), Vector2(0,0)]

var prev_position:Vector2
var pos_diff:Vector2
var prev_pos_diff:Vector2

@onready var anim_tree:AnimationTree = $AnimTree
@onready var anim_player:AnimationPlayer = $AnimationPlayer
@onready var sprite:Sprite2D = $Sprite

func _ready() -> void:
	anim_tree.active = true
	set_physics_process(true)

func _process(_delta:float) -> void:
	anim_tree.set("parameters/move/blend_position", blend_position)
	
func _physics_process(_delta: float) -> void: 
	pos_diff = global_position - prev_position
	blend_position = signf(pos_diff.x)

	# If the current direction (pos_diff.x) is pointing to the right, flip the sprite
	# If facing left, don't flip
	if signf(pos_diff.x) == 1:
		sprite.flip_h = true
	elif signf(pos_diff.x) == -1:
		sprite.flip_h = false
	else:
		# If the sprite has stopped, but the sprite previously had been been pointing right,
		# flip the sprite
		if signf(pos_diff.x == 0) and signf(prev_pos_diff.x) == 1:
			sprite.flip_h = true 
		elif signf(pos_diff.x == 0) and signf(prev_pos_diff.x) == -1:
			sprite.flip_h = false

	#prev_position[ally_number-1] = global_position
	prev_position = global_position
	prev_pos_diff = pos_diff
	
func stop_animation() -> void:
	pos_diff = Vector2(0,0)	
	
func death_anim() -> void:
	anim_player.play("death")
	await anim_player.animation_finished	
	
func attack_anim() -> void:
	anim_player.play("attack")
	await anim_player.animation_finished
