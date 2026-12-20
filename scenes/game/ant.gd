class_name Player
extends CharacterBody2D

signal player_dies
signal attach_ally(ally_number:int)
signal kill_enemy(enemy:Enemy)
const SPEED = 500.0
const JUMP_VELOCITY = -1250
var coyote_frames:float = 30.0
var coyote:bool = false
var last_floor:bool = false
var jumping:bool = false
var in_cage:int = 0
var can_kill:int = 0
var last_direction:float
var num_allies:int = 0
@export var coyote_time:float = 0.1
@export var jump_buffer_time:float = 0.1

var _coyote_timer:float = 0.0
var _jump_buffer_timer:float = 0.0
var dead:bool = false

@onready var anim_tree:AnimationTree = $AnimationTree
@onready var sprite:Sprite2D = $Sprite

@onready var state_machine:AnimationNodeStateMachinePlayback = $AnimationTree.get("parameters/playback")

func _ready() -> void:
	anim_tree.active = true

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if (in_cage != 0):
			attach_ally.emit(in_cage)
			num_allies = num_allies + 1
		if (can_kill != 0):
			kill_enemy.emit(can_kill)
		pass # make bug follow

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta * 3
		_coyote_timer -= delta
	else:
		_coyote_timer = coyote_time

	if Input.is_action_just_pressed("up"):
		_jump_buffer_timer = jump_buffer_time
	else:
		_jump_buffer_timer -= delta

	if _jump_buffer_timer > 0.0 and _coyote_timer > 0.0:
		velocity.y = JUMP_VELOCITY
		_jump_buffer_timer = 0.0
		_coyote_timer = 0.0

	if Input.is_action_just_released("up") and velocity.y < 0.0:
		velocity.y *= 0.1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction:float = Input.get_axis("left", "right")
	anim_tree.set("parameters/move/blend_position", direction)
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if direction < 0:
		sprite.flip_h = false
	elif direction > 0:
		sprite.flip_h = true

	if direction == 0 and last_direction > 0:
		sprite.flip_h = true
	elif direction == 0 and last_direction < 0:
		sprite.flip_h = false

	move_and_slide()
	
	last_direction = direction	
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if (body is Player):
		dead = true
		# stop player movement
		# trigger animation
		player_dies.emit()
	pass # Replace with function body.

func _on_cage_body_entered(body: Node2D, extra_arg_0: int) -> void:
	if (body is Player):
		in_cage = extra_arg_0

func _on_cage_body_exited(body: Node2D) -> void:
	if (body is Player):
		in_cage = 0

enum ENEMY_INTERACTIONS {
	ENTER_DEATH,
	ENTER_KILL,
	EXIT_KILL
}

#func _on_enemy_1_enemy_interact(interaction: int) -> void:
#	match interaction:
#		ENEMY_INTERACTIONS.ENTER_DEATH:
#			dead = true
#		ENEMY_INTERACTIONS.ENTER_KILL:
#			can_kill = 1
#		ENEMY_INTERACTIONS.EXIT_KILL:
#			can_kill = 0
#	pass # Replace with function body.


#func _on_enemy_2_enemy_interact(interaction: int) -> void:
#	match interaction:
#		ENEMY_INTERACTIONS.ENTER_DEATH:
#			dead = true
#		ENEMY_INTERACTIONS.ENTER_KILL:
#			can_kill = 2
#		ENEMY_INTERACTIONS.EXIT_KILL:
#			can_kill = 0

func _on_enemy_enemy_interact(interaction: int, extra_arg_0: int) -> void:
	match interaction:
		ENEMY_INTERACTIONS.ENTER_DEATH:
			dead = true
		ENEMY_INTERACTIONS.ENTER_KILL:
			can_kill = extra_arg_0 
		ENEMY_INTERACTIONS.EXIT_KILL:
			can_kill = 0
		

	
