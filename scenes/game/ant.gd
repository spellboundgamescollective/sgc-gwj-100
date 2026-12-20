class_name Player
extends CharacterBody2D

signal player_dies
signal attach_ally(ally_number:Ally)
signal kill_enemy(enemy:Enemy)
signal win_condition

const SPEED = 500.0
const JUMP_VELOCITY = -1250

var coyote_frames:float = 30.0
var coyote:bool = false
var last_floor:bool = false
var jumping:bool = false
var in_cage:Cage = null # Which cage the player is in
var can_kill:Enemy = null # Which enemy the player can kill
var killer_enemy:Enemy = Enemy.new() 
var last_direction:float
var num_allies:int = 0
@export var coyote_time:float = 0.1
@export var jump_buffer_time:float = 0.1
@export var blend_position:float = 0.0

var _coyote_timer:float = 0.0
var _jump_buffer_timer:float = 0.0
var dead:bool = false
@onready var anim_tree:AnimationTree = $AnimationTree
@onready var sprite:Sprite2D = $Sprite
@onready var anim_player:AnimationPlayer = $AnimationPlayer
@onready var audio:AudioStreamPlayer = $AudioStreamPlayer

@onready var state_machine:AnimationNodeStateMachinePlayback = $AnimationTree.get("parameters/playback")
func _ready() -> void:
	anim_tree.active = true
	killer_enemy.toughness = -1
	audio.stream = load("res://assets/sound_fx/Jump.wav")

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if (in_cage != null):
			attach_ally.emit(in_cage.get_node("Ally2"))
		if (can_kill != null):
			if(can_kill.toughness < 0):
				anim_player.play("death")
				await anim_player.animation_finished
				player_dies.emit()
			kill_enemy.emit(can_kill)
	
	anim_tree.set("parameters/move/blend_position", blend_position)

	if (num_allies >= 5):
		win_condition.emit()
		
		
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
		audio.play()
		_jump_buffer_timer = 0.0
		_coyote_timer = 0.0

	if Input.is_action_just_released("up") and velocity.y < 0.0:
		velocity.y *= 0.1

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction:float = Input.get_axis("left", "right")
	blend_position = direction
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

func _on_cage_body_entered(cage:Cage) -> void:
		in_cage = cage

func _on_cage_body_exited(body: Node2D) -> void:
	if (body is Player):
		in_cage = null

func _on_enemy_interact(enemy: Enemy) -> void:
	if num_allies >= enemy.toughness:
		can_kill = enemy
	else:
		can_kill = killer_enemy

func _on_player_leaves_interact_box() -> void:
	can_kill = null
	
func attack_anim() -> void:
	anim_player.play("attack")
	
func death_anim() -> void:
	anim_player.play("death")
	await anim_player.animation_finished
	sprite.texture = load("res://assets/animations/main_character_death/Untitled_Artwork-8.png")

func run_anim() -> void:
	anim_player.play("running")
	
