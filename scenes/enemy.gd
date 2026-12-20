class_name Enemy
extends Node2D

signal player_enters_interact_box(enemy:Enemy)
signal player_leaves_interact_box
signal ant_player_dies


@export var toughness:int = 0

var is_aggroed:bool = false

@onready var projectile_path:Path2D = $ProjectilePath
@onready var timer:Timer = $ProjectilePath/Timer
@onready var anim_player:AnimationPlayer = $AnimationPlayer
@onready var sprite:Sprite2D = $Sprite


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if is_aggroed:
		pass

#func _on_death_box_body_entered(body: Node2D) -> void:
#	if(body is Player):
#		enemy_interact.emit(ENEMY_INTERACTIONS.ENTER_DEATH)

#func _on_kill_box_body_entered(body: Node2D) -> void:
#	if(body is Player):
#		enemy_interact.emit(ENEMY_INTERACTIONS.ENTER_KILL)

#func _on_kill_box_body_exited(body: Node2D) -> void:
#	if(body is Player):
#		enemy_interact.emit(ENEMY_INTERACTIONS.EXIT_KILL)

func _on_aggro_box_body_entered(body: Node2D) -> void:
	if(body is Player):
		is_aggroed = true
		var tween:Tween = get_tree().create_tween()
		tween.tween_property(sprite, "rotation", 0, 0.25)
		tween.parallel().tween_property(sprite, "position", Vector2(0,0), 0.25)
		timer.start()
		
	anim_player.play("label_show")

func _on_aggro_box_body_exited(body: Node2D) -> void:
	if(body is Player):
		is_aggroed = false
		var tween:Tween = get_tree().create_tween()
		tween.tween_property(sprite, "rotation", -50.5, 0.25)
		tween.parallel().tween_property(sprite, "position", Vector2(-1, 88), 0.25)
		timer.stop()
		timer.timeout
	anim_player.play("label_hide")

func _on_projectile_path_ant_player_dies() -> void:
	ant_player_dies.emit()


func _on_interact_box_body_entered(body: Node2D) -> void:
	if(body is Player):
		player_enters_interact_box.emit(self)


func _on_interact_box_body_exited(body: Node2D) -> void:
	if(body is Player):
		player_leaves_interact_box.emit()
