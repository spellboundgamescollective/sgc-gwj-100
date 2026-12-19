extends AudioStreamPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_animation_tree_animation_started(anim_name: StringName) -> void:
	match anim_name:
		"jumping":
			self.get_stream_playback()
	pass # Replace with function body.
