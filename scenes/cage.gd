extends Area2D


@onready var label:Label = $Label
@onready var anim:AnimationPlayer = $AnimationPlayer
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if (body is Player):
		label.show()
		anim.play("label_show")

func _on_body_exited(body: Node2D) -> void:
	if (body is Player):
		label.hide()
		anim.play("label_hide")
