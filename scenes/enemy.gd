extends Node2D

signal enemy_interact(interaction:ENEMY_INTERACTIONS)

enum ENEMY_INTERACTIONS {
	ENTER_DEATH,
	ENTER_KILL,
	EXIT_KILL
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_death_box_body_entered(body: Node2D) -> void:
	if(body is Player):
		enemy_interact.emit(ENEMY_INTERACTIONS.ENTER_DEATH)

func _on_kill_box_body_entered(body: Node2D) -> void:
	if(body is Player):
		enemy_interact.emit(ENEMY_INTERACTIONS.ENTER_KILL)

func _on_kill_box_body_exited(body: Node2D) -> void:
	if(body is Player):
		enemy_interact.emit(ENEMY_INTERACTIONS.EXIT_KILL)
