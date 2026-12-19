class_name Projectile
extends PathFollow2D

@export var speed:float = 0.5 

signal kill_player

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	progress_ratio += delta*speed
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if(body is Player):
		kill_player.emit()
	pass # Replace with function body.
