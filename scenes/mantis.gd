extends Area2D

@onready var anim_player:AnimationPlayer = $AnimationPlayer
@onready var sprite:Sprite2D = $MantisSprite

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_anim(animation:String) -> void:
	anim_player.play(animation)
	
func set_texture(texture:String) -> void:
	sprite.texture = load("res://assets/game_guillotine/"+str(texture)+".png")
