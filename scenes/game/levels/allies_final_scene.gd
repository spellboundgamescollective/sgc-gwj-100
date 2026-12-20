extends Node2D

@onready var allies:Array[Ally] = [$Ally1,$Ally2,$Ally3,$Ally4,$Ally5]
# Called when the node enters the scene tree for @onready the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func set_group_blend_position(value:float) -> void:
	for ally in allies:
		ally.anim_tree.active = true
		ally.blend_position = value
		
func turn_off_group_physics() -> void:
	for ally in allies:
		ally.set_physics_process(false)
		ally.sprite.flip_h = false
		

func group_attack() -> void:
	for ally in allies:
		ally.attack_anim()
		await get_tree().create_timer(randf()/3).timeout
