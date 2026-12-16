extends Path2D

const MAX_PROJECTILES:int = 5

var num_projectiles:int = 0
var projectile:PackedScene = preload("res://scenes/game/projectile.tscn")

signal ant_player_dies

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Creates a projectile using the projectile scene, containing a PathFollow2D with the projectile inside
func spawn_projectile() -> void:
	var instance:Projectile = projectile.instantiate()
	add_child(instance)
	instance.kill_player.connect(_on_player_kill)

# Kill's the last projectile created, which always lives at entry 1 in the array
func kill_projectile() -> void:
	var children:Array[Node] = get_children()
	children[1].queue_free()

# Kills the last projectile if there are 5 projectiles, then always adds a new projectile
func _on_timer_timeout() -> void:
	if(num_projectiles >= MAX_PROJECTILES):
		kill_projectile()
	else:
		num_projectiles += 1
	spawn_projectile()

func _on_player_kill() -> void:
	ant_player_dies.emit()
