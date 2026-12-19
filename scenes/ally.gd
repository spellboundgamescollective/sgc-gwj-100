extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var prev_position:Vector2
var vel:Vector2

@onready var anim_tree:AnimationTree = $AnimationTree

func _ready() -> void:
	anim_tree.active = true
	
func _physics_process(delta: float) -> void: 
	vel = (global_position - prev_position)/delta
	print(sign(vel.x))
	anim_tree.set("parameters/move/blend_position", sign(vel.x))
	prev_position = global_position
