class_name Cage

extends Area2D

signal cage_entered(cage:Cage)

@onready var label:Label = $Label
@onready var anim:AnimationPlayer = $AnimationPlayer
@onready var cageAudio:AudioStreamPlayer2D = $CageAudioPlayer
@onready var allyAudio:AudioStreamPlayer2D = $AllyAudioPlayer
@onready var sprite:Sprite2D = $CageSprite

var is_occupied:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		if is_occupied:
			sprite.hide()
			cageAudio.play()
			allyAudio.play()
	pass

func _on_body_entered(body: Node2D) -> void:
	if (body is Player):
		label.show()
		anim.play("label_show")
		is_occupied = true
		cage_entered.emit(self)
		pass

func _on_body_exited(body: Node2D) -> void:
	if (body is Player):
		label.hide()
		anim.play("label_hide")
		is_occupied = false
